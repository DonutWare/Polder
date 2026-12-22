import "dart:async";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "package:polder_core/models/account.dart";
import "package:polder_core/models/token_pair.dart";
import "package:polder_core/models/user.dart";
import "package:polder_core/providers/polder_api_provider.dart";
import "package:polder_core/providers/service_providers.dart";
import "package:polder_core/services/api/api_exceptions.dart";
import "package:polder_core/services/storage/credentials_store.dart";

/// The signed-in account, or null when signed out.
final accountProvider = AsyncNotifierProvider<AccountNotifier, Account?>(AccountNotifier.new);

final currentAccountProvider = Provider<Account?>((ref) => ref.watch(accountProvider).value);

final sessionEndedProvider = Provider<bool>(
  (ref) => ref.watch(currentAccountProvider.select((account) => account?.sessionEnded ?? false)),
);

final continueOfflineProvider = NotifierProvider<ContinueOfflineNotifier, bool>(ContinueOfflineNotifier.new);

class ContinueOfflineNotifier extends Notifier<bool> {
  @override
  bool build() {
    ref.watch(sessionEndedProvider);
    return false;
  }

  void continueOffline() => state = ref.read(sessionEndedProvider);

  void signInAgain() => state = false;
}

class AccountNotifier extends AsyncNotifier<Account?> {
  CredentialsStore get _store => ref.read(credentialsStoreProvider);

  @override
  Future<Account?> build() async {
    final store = _store;
    final changes = store.changes.listen((_) => _followStore());
    ref.onDispose(changes.cancel);
    final account = await store.load();
    if (store case final SharedAccountCredentialsStore shared) unawaited(_revokeSuperseded(shared));
    return account;
  }

  Future<void> _followStore() async {
    if (state.isLoading) return;
    final stored = await _store.load();
    if (ref.mounted && stored != state.value) state = AsyncData(stored);
  }

  Future<void> _revokeSuperseded(SharedAccountCredentialsStore store) async {
    final superseded = await store.takeSuperseded();
    if (superseded != null && !superseded.sessionEnded) await _revokeQuietly(superseded);
  }

  Future<void> signIn(Account account) async {
    // Let the stored account load first, or it would overwrite this one when it arrives.
    final previous = await future;
    final signedIn = previous?.id == account.id
        ? account.copyWith(localUrl: previous!.localUrl, serverId: previous.serverId)
        : account;
    state = AsyncData(signedIn);
    await _store.save(signedIn);
  }

  Future<void> storeTokens(String accountId, TokenPair tokens) =>
      _updateStored((account) => account.id == accountId ? account.withTokens(tokens) : null);

  Future<void> storeUser(User user) => _updateStored(
    (account) => account.user.id == user.id && account.user != user ? account.copyWith(user: user) : null,
  );

  Future<void> _updateStored(Account? Function(Account account) change) async {
    final current = state.value ?? await future;
    final stored = await _store.load();
    final base = stored?.id == current?.id ? stored : null;
    final updated = base == null ? null : change(base);
    if (updated == null || state.value?.id != updated.id) return;
    state = AsyncData(updated);
    await _store.save(updated);
  }

  Future<void> setLocalUrl(String accountId, String? localUrl) => _updateStored(
    (account) => account.id == accountId && account.localUrl != localUrl ? account.copyWith(localUrl: localUrl) : null,
  );

  Future<void> storeServerId(String accountId, String serverId) => _updateStored(
    (account) => account.id == accountId && account.serverId != serverId ? account.copyWith(serverId: serverId) : null,
  );

  Future<void> endSession(String accountId) =>
      _updateStored((account) => account.id == accountId && !account.sessionEnded ? account.endSession() : null);

  Future<void> signOut() async {
    final account = state.value ?? await future;
    if (account != null && !account.sessionEnded) await _revokeQuietly(account);
    await _clear();
    await ref.read(clearServerImagesProvider)();
  }

  Future<void> _clear() async {
    await future;
    state = const AsyncData(null);
    await _store.clear();
  }

  Future<void> _revokeQuietly(Account account) async {
    try {
      await ref.read(serverPolderApiProvider(account.serverUrl)).logout(account.refreshToken);
    } on ApiException {
      return;
    }
  }
}
