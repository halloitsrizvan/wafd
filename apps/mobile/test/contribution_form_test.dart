import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:darul_irfan_contributions/features/contributions/presentation/contribution_screen.dart';
import 'package:darul_irfan_contributions/l10n/app_localizations.dart';

void main() {
  testWidgets('renders one-time contribution form', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ContributionScreen(),
    ));
    expect(find.text('General contribution'), findsWidgets);
  });
}
