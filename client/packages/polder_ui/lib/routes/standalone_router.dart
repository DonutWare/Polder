import "package:material_ui/material_ui.dart";

import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:go_router/go_router.dart";
import "package:polder_ui/routes/route_extra_codec.dart";
import "package:polder_ui/routes/sign_in_routes.dart";
import "package:polder_ui/routes/up_scope.dart";
import "package:polder_ui/screens/login/login_screen.dart";
import "package:polder_ui/screens/settings/standalone_settings_screen.dart";
import "package:polder_ui/screens/two_factor/two_factor_setup_screen.dart";
import "package:polder_ui/widgets/navigation/standalone_shell.dart";

typedef LocationBuilder = Widget Function(Uri location);

typedef ShellChildWrapper = Widget Function(Widget child);

GoRouter createStandaloneRouter(
  Ref ref, {
  required SignInRoutes signIn,
  required String settings,
  required String Function(BuildContext context) title,
  required LocationBuilder home,
  GoRouterRedirect? homeRedirect,
  LocationBuilder? sidebar,
  LocationBuilder? rail,
  LocationBuilder? railFooter,
  LocationBuilder? sheetItems,
  Widget? sheetFooter,
  double sidebarWidth = 300,
  List<Widget> settingsGroups = const [],
  List<GoRoute> routes = const [],
  List<RouteBase> fullScreenRoutes = const [],
  ShellChildWrapper? wrapShellChild,
}) {
  final state = SignInState(ref);
  final router = GoRouter(
    initialLocation: signIn.home,
    extraCodec: const RouteExtraCodec(),
    refreshListenable: state,
    redirect: (_, route) => signIn.redirect(state.snapshot, route.uri),
    routes: [
      standalonePage(signIn.login, (_) => const LoginScreen()),
      standalonePage(signIn.twoFactorSetup, (_) => const TwoFactorSetupScreen()),
      ...fullScreenRoutes,
      ShellRoute(
        builder: (context, route, child) => StandaloneShell(
          title: title(context),
          location: route.uri,
          sidebar: sidebar?.call(route.uri),
          rail: rail?.call(route.uri),
          railFooter: railFooter?.call(route.uri),
          sheetItems: sheetItems?.call(route.uri),
          sheetFooter: sheetFooter,
          sidebarWidth: sidebarWidth,
          child: wrapShellChild?.call(child) ?? child,
        ),
        routes: [
          standalonePage(signIn.home, (location) => UpScope(child: home(location)), redirect: homeRedirect),
          standalonePage(settings, (_) => UpScope(child: StandaloneSettingsScreen(groups: settingsGroups))),
          ...routes,
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    state.dispose();
  });
  return router;
}

GoRoute standalonePage(String path, LocationBuilder page, {GoRouterRedirect? redirect}) => GoRoute(
  path: path,
  redirect: redirect,
  pageBuilder: (_, state) => MaterialPage<void>(key: state.pageKey, child: page(state.uri)),
);
