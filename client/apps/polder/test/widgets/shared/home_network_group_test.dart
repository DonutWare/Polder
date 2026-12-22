import "package:material_ui/material_ui.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http/http.dart" as http;

import "package:polder_core/models/account.dart";
import "package:polder_core/providers/account_provider.dart";
import "package:polder_core/providers/connection/server_route_provider.dart";
import "package:polder_ui/widgets/shared/home_network_group.dart";

import "../../support/localized_app.dart";
import "../../support/provider_harness.dart";
import "../../support/scripted_client.dart";
import "../../support/server_info_answer.dart";

void main() {
  const localUrl = "http://192.168.1.10:6060";
  const answerDelay = Duration(milliseconds: 500);

  late bool localUp;
  late ProviderHarness harness;

  Future<http.StreamedResponse> handle(RecordedRequest request) async {
    await Future<void>.delayed(answerDelay);
    if (request.url.origin == localUrl && !localUp) throw http.ClientException("no route to host");
    return serverInfoAnswer(request, instanceId: "4f2a");
  }

  Future<void> show(WidgetTester tester, Account account) async {
    harness = ProviderHarness(httpClient: ScriptedClient(handle), account: account);
    addTearDown(harness.dispose);
    await harness.container.read(accountProvider.future);
    await tester.pumpWidget(
      localizedApp(harness.container, const Scaffold(body: SingleChildScrollView(child: HomeNetworkGroup()))),
    );
    await tester.pump(answerDelay);
    await tester.pumpAndSettle();
  }

  Future<void> save(WidgetTester tester, String address) async {
    await tester.enterText(find.byType(TextField), address);
    await tester.pump();
    await tester.tap(find.text("Save"));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  setUp(() => localUp = true);

  testWidgets("saving an address the server answers at connects to it and says so", (tester) async {
    await show(tester, testAccount().copyWith(serverId: "4f2a"));

    await save(tester, "192.168.1.10:6060");
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.text("Connected directly to the server"), findsOneWidget);
    expect(find.text("Connected directly at 192.168.1.10:6060"), findsOneWidget);
    expect(find.widgetWithText(TextField, localUrl), findsOneWidget);
    expect(harness.container.read(serverRouteProvider), isTrue);
  });

  testWidgets("an address typed with capitals is recognized as connected", (tester) async {
    await show(tester, testAccount().copyWith(serverId: "4f2a"));

    await save(tester, "NAS.local:6060");
    await tester.pumpAndSettle();

    expect(find.text("Connected directly to the server"), findsOneWidget);
  });

  testWidgets("saving an address nothing answers at keeps it and says so", (tester) async {
    localUp = false;
    await show(tester, testAccount().copyWith(serverId: "4f2a"));

    await save(tester, "192.168.1.10:6060");
    await tester.pumpAndSettle();

    expect(find.textContaining("doesn't answer at that address"), findsOneWidget);
    expect(harness.container.read(currentAccountProvider)?.localUrl, localUrl);
    expect(harness.container.read(serverRouteProvider), isFalse);
  });

  testWidgets("clearing the address goes back to the public one", (tester) async {
    await show(tester, testAccount().copyWith(serverId: "4f2a", localUrl: localUrl));
    expect(harness.container.read(serverRouteProvider), isTrue);

    await save(tester, "");
    await tester.pump(answerDelay);
    await tester.pumpAndSettle();

    expect(find.text("Connected through cloud.test"), findsOneWidget);
    expect(harness.container.read(currentAccountProvider)?.localUrl, isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets("leaving the settings while saving still says how it went", (tester) async {
    await show(tester, testAccount().copyWith(serverId: "4f2a"));

    await save(tester, "192.168.1.10:6060");
    await tester.pumpWidget(localizedApp(harness.container, const Scaffold()));
    await tester.pump(const Duration(seconds: 3));

    expect(find.text("Connected directly to the server"), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
