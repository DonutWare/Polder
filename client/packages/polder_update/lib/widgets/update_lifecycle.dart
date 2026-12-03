import "dart:async";
import "dart:ui" as ui;

import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter/widgets.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "package:polder_update/providers/update_provider.dart";

class UpdateLifecycle extends ConsumerStatefulWidget {
  const UpdateLifecycle({required this.child, this.handleQuit = false, super.key});

  final Widget child;
  final bool handleQuit;

  @override
  ConsumerState<UpdateLifecycle> createState() => _UpdateLifecycleState();
}

class _UpdateLifecycleState extends ConsumerState<UpdateLifecycle> {
  static final _isDesktop =
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux);

  AppLifecycleListener? _lifecycle;
  bool _quitting = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual(updateProvider.select((state) => state.phase), (_, _) {});
    if (!widget.handleQuit || !_isDesktop) return;
    _lifecycle = AppLifecycleListener(onExitRequested: _onExitRequested);
    ref.listenManual(updateProvider.select((state) => state.restartRequested), (previous, next) {
      if (next && !(previous ?? false)) unawaited(_restart());
    });
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    super.dispose();
  }

  Future<ui.AppExitResponse> _onExitRequested() async {
    if (!_quitting) await ref.read(updateProvider.notifier).installBeforeQuit(relaunch: false);
    return ui.AppExitResponse.exit;
  }

  Future<void> _restart() async {
    if (_quitting) return;
    _quitting = true;
    final notifier = ref.read(updateProvider.notifier);
    if (await notifier.installBeforeQuit(relaunch: true)) {
      await ServicesBinding.instance.exitApplication(ui.AppExitType.required);
      return;
    }
    _quitting = false;
    notifier.cancelRestart();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
