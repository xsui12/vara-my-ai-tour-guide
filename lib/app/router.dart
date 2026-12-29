import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

final varaRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const VaraHomePage(),
    ),
  ],
);

class VaraHomePage extends StatelessWidget {
  const VaraHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Center(
        child: Text(l10n.foundationMessage),
      ),
    );
  }
}
