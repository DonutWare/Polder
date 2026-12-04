import "package:flutter_riverpod/flutter_riverpod.dart";

import "package:polder_core/providers/polder_api_provider.dart";

/// The address nearest to a point, or null when the server knows none or cannot look it up.
final addressAtProvider = FutureProvider.autoDispose.family<String?, ({double latitude, double longitude})>((
  ref,
  point,
) async {
  try {
    return await ref.watch(polderApiProvider).addressAt(point);
  } catch (_) {
    return null;
  }
});
