import "package:material_ui/material_ui.dart";

import "package:flutter/foundation.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:iconsax_plus/iconsax_plus.dart";

import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/providers/connection/server_route_provider.dart";
import "package:polder_ui/util/localization_helper.dart";
import "package:polder_ui/widgets/shared/loading_button.dart";
import "package:polder_ui/widgets/shared/nav_group.dart";

class HomeNetworkGroup extends ConsumerWidget {
  const HomeNetworkGroup({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(currentAccountProvider);
    final connectedLocally = ref.watch(serverRouteProvider);
    if (account == null || kIsWeb) return const SizedBox.shrink();
    final localized = context.localized;
    return NavGroup(
      title: localized.homeNetwork,
      children: [
        ListTile(
          leading: Icon(connectedLocally ? IconsaxPlusLinear.home_wifi : IconsaxPlusLinear.global),
          title: Text(
            connectedLocally
                ? localized.homeNetworkConnectedLocal(_shown(account.localUrl ?? ""))
                : localized.homeNetworkConnectedPublic(_shown(account.serverUrl)),
          ),
        ),
        _LocalAddressForm(saved: account.localUrl ?? ""),
      ],
    );
  }

  static String _shown(String url) => Uri.tryParse(url)?.authority ?? url;
}

class _LocalAddressForm extends ConsumerStatefulWidget {
  const _LocalAddressForm({required this.saved});

  final String saved;

  @override
  ConsumerState<_LocalAddressForm> createState() => _LocalAddressFormState();
}

class _LocalAddressFormState extends ConsumerState<_LocalAddressForm> {
  late final _address = TextEditingController(text: widget.saved)..addListener(() => setState(() {}));
  var _saving = false;

  @override
  void didUpdateWidget(_LocalAddressForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.saved != widget.saved) _address.text = widget.saved;
  }

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  bool get _changed => normalizeLocalAddress(_address.text) != normalizeLocalAddress(widget.saved);

  @override
  Widget build(BuildContext context) {
    final localized = context.localized;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          TextField(
            controller: _address,
            keyboardType: TextInputType.url,
            autocorrect: false,
            decoration: InputDecoration(
              labelText: localized.homeNetworkAddress,
              hintText: "192.168.1.10:6060",
              helperText: localized.homeNetworkHint,
              helperMaxLines: 4,
            ),
            onSubmitted: (_) => _changed ? _save() : null,
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: LoadingButton(label: localized.save, loading: _saving, onPressed: _changed ? _save : null),
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final localized = context.localized;
    final localUrl = normalizeLocalAddress(_address.text);
    setState(() => _saving = true);
    final connectedLocally = await ref.read(serverRouteProvider.notifier).useLocalAddress(localUrl);
    if (localUrl != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(connectedLocally ? localized.homeNetworkFound : localized.homeNetworkNotFound)),
      );
    }
    if (mounted) setState(() => _saving = false);
  }
}
