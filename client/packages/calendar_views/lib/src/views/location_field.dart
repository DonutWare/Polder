import "dart:async";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:iconsax_plus/iconsax_plus.dart";
import "package:material_ui/material_ui.dart";

import "package:calendar_views/l10n/generated/calendar_localizations.dart";
import "package:calendar_views/src/source/calendar_places.dart";

class LocationField extends ConsumerStatefulWidget {
  const LocationField({required this.controller, required this.decoration, super.key});

  static const _typingPause = Duration(milliseconds: 300);
  static const _shortestQuery = 3;

  final TextEditingController controller;
  final InputDecoration decoration;

  @override
  ConsumerState<LocationField> createState() => _LocationFieldState();
}

class _LocationFieldState extends ConsumerState<LocationField> {
  final _focus = FocusNode();
  String? _chosen;

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  Future<Iterable<PlaceSuggestion>> _suggestions(CalendarPlaces places, TextEditingValue value) async {
    final query = value.text.trim();
    if (query.length < LocationField._shortestQuery || query == _chosen) return const [];
    await Future<void>.delayed(LocationField._typingPause);
    if (!mounted || widget.controller.text.trim() != query) return const [];
    try {
      return await places.suggest(query);
    } catch (_) {
      return const [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final places = ref.watch(calendarPlacesProvider);
    if (places == null) return TextField(controller: widget.controller, decoration: widget.decoration);
    return RawAutocomplete<PlaceSuggestion>(
      textEditingController: widget.controller,
      focusNode: _focus,
      displayStringForOption: (place) => place.label,
      optionsBuilder: (value) => _suggestions(places, value),
      onSelected: (place) => setState(() => _chosen = place.label),
      fieldViewBuilder: (context, controller, focus, submit) => ValueListenableBuilder(
        valueListenable: controller,
        builder: (context, value, _) => TextField(
          controller: controller,
          focusNode: focus,
          onSubmitted: (_) => submit(),
          decoration: widget.decoration.copyWith(
            suffixIcon: value.text.trim() == _chosen
                ? Tooltip(
                    message: CalendarLocalizations.of(context).locationFound,
                    child: Icon(IconsaxPlusBold.location_tick, color: Theme.of(context).colorScheme.primary),
                  )
                : null,
          ),
        ),
      ),
      optionsViewBuilder: (context, select, options) => _SuggestionList(options: options, onSelected: select),
    );
  }
}

class _SuggestionList extends StatelessWidget {
  const _SuggestionList({required this.options, required this.onSelected});

  static const _maxHeight = 320.0;

  final Iterable<PlaceSuggestion> options;
  final AutocompleteOnSelected<PlaceSuggestion> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final highlighted = AutocompleteHighlightedOption.of(context);
    return Align(
      alignment: AlignmentDirectional.topStart,
      child: Material(
        elevation: 4,
        clipBehavior: Clip.antiAlias,
        borderRadius: BorderRadius.circular(12),
        color: theme.colorScheme.surfaceContainerHigh,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: _maxHeight),
          child: ListView(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            children: [
              for (final (index, place) in options.indexed)
                ListTile(
                  selected: index == highlighted,
                  leading: const Icon(IconsaxPlusLinear.location),
                  title: Text(place.name),
                  subtitle: place.address.isEmpty ? null : Text(place.address),
                  onTap: () => onSelected(place),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
