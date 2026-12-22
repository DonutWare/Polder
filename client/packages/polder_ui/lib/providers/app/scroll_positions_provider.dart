import "package:flutter/widgets.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "package:polder_core/providers/account_provider.dart";

final scrollPositionsProvider = Provider<PageStorageBucket>((ref) {
  ref.watch(currentAccountProvider.select((account) => account?.id));
  return PageStorageBucket();
});
