import 'package:material_ui/material_ui.dart';
import 'package:darul_irfan_contributions/l10n/app_localizations.dart';
import 'router/router.dart';
import 'theme/theme.dart';

class ContributionApp extends StatelessWidget {
  const ContributionApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp.router(
      title: 'Darul Irfan Contributions',
      theme: appTheme,
      routerConfig: appRouter,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales);
}
