import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:flutter_test/flutter_test.dart";
import "package:iconsax_plus/iconsax_plus.dart";
import "package:material_ui/material_ui.dart";

import "package:calendar_views/calendar_views.dart";
import "package:calendar_views/src/views/location_field.dart";

class _FakePlaces implements CalendarPlaces {
  final queries = <String>[];

  @override
  Future<List<PlaceSuggestion>> suggest(String query) async {
    queries.add(query);
    return const [
      PlaceSuggestion(
        name: "Rijksmuseum",
        address: "Museumstraat 1, 1071 XX Amsterdam",
        label: "Rijksmuseum, Museumstraat 1, 1071 XX Amsterdam",
      ),
    ];
  }

  @override
  Widget map(String location, Size size, {bool attributed = true}) => const SizedBox.shrink();

  @override
  Future<void> open(String location) async {}
}

void main() {
  Future<TextEditingController> pumpField(WidgetTester tester, _FakePlaces places) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [calendarPlacesProvider.overrideWithValue(places)],
        child: MaterialApp(
          localizationsDelegates: CalendarLocalizations.localizationsDelegates,
          home: Scaffold(
            body: LocationField(controller: controller, decoration: const InputDecoration()),
          ),
        ),
      ),
    );
    return controller;
  }

  testWidgets("suggests places once typing pauses and marks a chosen one as found", (tester) async {
    final places = _FakePlaces();
    final controller = await pumpField(tester, places);

    await tester.enterText(find.byType(TextField), "Rij");
    await tester.enterText(find.byType(TextField), "Rijks");
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(places.queries, ["Rijks"]);
    expect(find.text("Museumstraat 1, 1071 XX Amsterdam"), findsOneWidget);

    await tester.tap(find.text("Rijksmuseum"));
    await tester.pumpAndSettle();

    expect(controller.text, "Rijksmuseum, Museumstraat 1, 1071 XX Amsterdam");
    expect(find.byIcon(IconsaxPlusBold.location_tick), findsOneWidget);

    await tester.enterText(find.byType(TextField), "Somewhere else");
    await tester.pump();
    expect(find.byIcon(IconsaxPlusBold.location_tick), findsNothing);
    await tester.pump(const Duration(milliseconds: 400));
  });

  testWidgets("is a plain text field without places", (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: LocationField(controller: controller, decoration: const InputDecoration()),
          ),
        ),
      ),
    );
    expect(find.byType(RawAutocomplete<PlaceSuggestion>), findsNothing);
    expect(find.byType(TextField), findsOneWidget);
  });
}
