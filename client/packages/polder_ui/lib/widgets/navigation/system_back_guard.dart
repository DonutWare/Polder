import "package:flutter/widgets.dart";

import "package:go_router/go_router.dart";

import "package:polder_ui/polder_ui_config.dart";
import "package:polder_ui/routes/history_back.dart";
import "package:polder_ui/widgets/navigation/intercept_back.dart";

class SystemBackGuard extends StatelessWidget {
  const SystemBackGuard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final router = GoRouter.of(context);
    final location = router.state.uri;
    final canExit =
        !router.canPop() &&
        readPolderUiConfig(context).upFrom(location, single: true) == null &&
        HistoryBack.previousFrom(context, location: location.toString()) == null;
    return ListenableBuilder(
      listenable: InterceptBack.changes,
      builder: (context, child) => PopScope(canPop: canExit && !InterceptBack.hasInterceptors, child: child!),
      child: child,
    );
  }
}
