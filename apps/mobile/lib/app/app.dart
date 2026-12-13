import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'router/router.dart'; import 'theme/theme.dart';
class ContributionApp extends StatelessWidget { const ContributionApp({super.key}); @override Widget build(BuildContext context)=>MaterialApp.router(title:'Darul Irfan Contributions',theme:appTheme,routerConfig:appRouter,localizationsDelegates:AppLocalizations.localizationsDelegates,supportedLocales:AppLocalizations.supportedLocales); }

