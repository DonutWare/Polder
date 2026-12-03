import "dart:async";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:http/http.dart" as http;

import "package:polder_update/providers/package_info_provider.dart";
import "package:polder_core/providers/service_providers.dart";
import "package:polder_update/providers/update_preferences_provider.dart";
import "package:polder_update/services/update_feed.dart";
import "package:polder_update/services/update_manifest.dart";
import "package:polder_update/services/update_platform.dart";
import "package:polder_update/services/update_platform_factory.dart";
import "package:polder_update/services/update_selector.dart";
import "package:polder_update/update_source.dart";

final _updateHttpClientProvider = Provider<http.Client>((ref) {
  final shared = ref.watch(httpClientProvider);
  if (shared != null) return shared;
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

final updatePlatformProvider = Provider<UpdatePlatform>(
  (ref) => createUpdatePlatform(ref.watch(_updateHttpClientProvider), ref.watch(updateSourceProvider)),
);

final updateFeedProvider = Provider<UpdateFeed?>(
  (ref) => UpdateFeed.tryCreate(ref.watch(_updateHttpClientProvider), ref.watch(updateSourceProvider)),
);

/// Split Android APKs add 1000 × the ABI to their version code, so CI passes the plain build number too.
const _releaseBuild = int.fromEnvironment("POLDER_BUILD");

final currentBuildProvider = FutureProvider<int>((ref) async {
  if (_releaseBuild > 0) return _releaseBuild;
  return int.tryParse((await ref.watch(packageInfoProvider.future)).buildNumber) ?? 0;
});

enum UpdatePhase { disabled, idle, checking, upToDate, available, downloading, ready, failed }

class UpdateState {
  const UpdateState(
    this.phase, {
    this.manifest,
    this.inPlace = false,
    this.progress = 0,
    this.path,
    this.restartRequested = false,
  });

  final UpdatePhase phase;
  final UpdateManifest? manifest;
  final bool inPlace;
  final double progress;
  final String? path;
  final bool restartRequested;

  bool get busy => phase == UpdatePhase.checking || phase == UpdatePhase.downloading;
}

final updateProvider = NotifierProvider<UpdateNotifier, UpdateState>(UpdateNotifier.new);

class UpdateNotifier extends Notifier<UpdateState> {
  static const startupDelay = Duration(seconds: 30);
  static const interval = Duration(hours: 6);

  @override
  UpdateState build() {
    final enabled =
        ref.watch(buildChannelProvider).receivesUpdates &&
        ref.watch(updateFeedProvider) != null &&
        ref.watch(updatePlatformProvider).target != null;
    if (!enabled) return const UpdateState(UpdatePhase.disabled);

    final startup = Timer(startupDelay, () => unawaited(check()));
    final periodic = Timer.periodic(interval, (_) => unawaited(check()));
    ref.onDispose(() {
      startup.cancel();
      periodic.cancel();
    });
    ref.listen(updatePreferencesProvider.select((preferences) => preferences.value), (previous, next) {
      if (previous != null && next != null && previous != next) unawaited(_check(next));
    });
    return const UpdateState(UpdatePhase.idle);
  }

  Future<void> check() async => _check(await ref.read(updatePreferencesProvider.future));

  Future<void> _check(UpdatePreferences preferences) async {
    if (state.phase == UpdatePhase.disabled || state.busy || state.phase == UpdatePhase.ready) return;
    state = const UpdateState(UpdatePhase.checking);
    final UpdateManifest? manifest;
    try {
      manifest = await _newest(nightly: preferences.nightly);
    } catch (_) {
      state = const UpdateState(UpdatePhase.failed);
      return;
    }
    if (manifest == null) {
      state = const UpdateState(UpdatePhase.upToDate);
      return;
    }
    try {
      final inPlace = await ref.read(updatePlatformProvider).canInstallInPlace();
      if (inPlace && preferences.automatic) {
        await _download(manifest);
      } else {
        state = UpdateState(UpdatePhase.available, manifest: manifest, inPlace: inPlace);
      }
    } catch (_) {
      state = UpdateState(UpdatePhase.failed, manifest: manifest);
    }
  }

  Future<void> restartToUpdate() async {
    final manifest = state.manifest;
    if (state.phase == UpdatePhase.available && state.inPlace && manifest != null) {
      try {
        await _download(manifest);
      } catch (_) {
        state = UpdateState(UpdatePhase.failed, manifest: manifest);
      }
    }
    if (state.phase != UpdatePhase.ready) return;
    if (ref.read(updatePlatformProvider).installsWhileRunning) {
      await _installNow();
      return;
    }
    state = UpdateState(
      UpdatePhase.ready,
      manifest: state.manifest,
      inPlace: true,
      path: state.path,
      restartRequested: true,
    );
  }

  void cancelRestart() {
    if (!state.restartRequested) return;
    state = UpdateState(UpdatePhase.ready, manifest: state.manifest, inPlace: true, path: state.path);
  }

  Future<bool> installBeforeQuit({required bool relaunch}) async {
    final path = state.path;
    if (state.phase != UpdatePhase.ready || path == null) return true;
    try {
      await ref.read(updatePlatformProvider).install(path, relaunch: relaunch);
      return true;
    } on Exception {
      state = UpdateState(UpdatePhase.failed, manifest: state.manifest);
      return false;
    }
  }

  Future<void> _installNow() async {
    final manifest = state.manifest;
    try {
      await ref.read(updatePlatformProvider).install(state.path!, relaunch: true);
    } on Exception {
      state = UpdateState(UpdatePhase.failed, manifest: manifest);
    }
  }

  Future<UpdateManifest?> _newest({required bool nightly}) async {
    final feed = ref.read(updateFeedProvider)!;
    final platform = ref.read(updatePlatformProvider);
    final manifests = <UpdateManifest?>[];
    Object? failure;
    for (final channel in feedsToCheck(nightly: nightly)) {
      try {
        manifests.add(await feed.fetch(channel));
      } catch (error) {
        failure ??= error;
      }
    }
    if (manifests.isEmpty) throw failure!;
    return selectUpdate(
      currentBuild: await ref.read(currentBuildProvider.future),
      target: platform.target!,
      manifests: manifests,
    );
  }

  Future<void> _download(UpdateManifest manifest) async {
    state = UpdateState(UpdatePhase.downloading, manifest: manifest, inPlace: true);
    final path = await ref
        .read(updatePlatformProvider)
        .download(
          manifest,
          onProgress: (progress) {
            if ((progress * 100).floor() == (state.progress * 100).floor()) return;
            state = UpdateState(UpdatePhase.downloading, manifest: manifest, inPlace: true, progress: progress);
          },
        );
    state = UpdateState(UpdatePhase.ready, manifest: manifest, inPlace: true, path: path);
  }
}
