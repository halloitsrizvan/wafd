import 'package:material_ui/material_ui.dart';
import 'package:darul_irfan_contributions/l10n/app_localizations.dart';

class DemoBanner extends StatelessWidget {
  const DemoBanner({super.key});
  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      color: const Color(0xfffff0c9),
      padding: const EdgeInsets.all(9),
      child: Text(AppLocalizations.of(context)!.demoBanner,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold)));
}
