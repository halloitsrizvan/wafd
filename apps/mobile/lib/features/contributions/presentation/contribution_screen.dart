import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:darul_irfan_contributions/l10n/app_localizations.dart';

class ContributionScreen extends StatefulWidget {
  const ContributionScreen({super.key});
  @override
  State<ContributionScreen> createState() => _State();
}

class _State extends State<ContributionScreen> {
  final form = GlobalKey<FormState>();
  String option = 'general';
  int amount = 1000;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final fixed = {'s1': 3500, 's3': 10500, 's6': 21000, 's12': 42000}[option];
    return Scaffold(
        appBar: AppBar(title: Text(l.contribute)),
        body: Form(
            key: form,
            child: ListView(padding: const EdgeInsets.all(20), children: [
              DropdownButtonFormField(
                  initialValue: option,
                  decoration:
                      const InputDecoration(labelText: 'Contribution option'),
                  items: const [
                    DropdownMenuItem(
                        value: 'general', child: Text('General contribution')),
                    DropdownMenuItem(
                        value: 's1', child: Text('Sponsorship · 1 month')),
                    DropdownMenuItem(
                        value: 's3', child: Text('Sponsorship · 3 months')),
                    DropdownMenuItem(
                        value: 's6', child: Text('Sponsorship · 6 months')),
                    DropdownMenuItem(
                        value: 's12', child: Text('Sponsorship · 1 year'))
                  ],
                  onChanged: (v) => setState(() => option = v!)),
              const SizedBox(height: 16),
              if (fixed == null)
                Wrap(
                    spacing: 8,
                    children: [500, 1000, 2500]
                        .map((v) => ChoiceChip(
                            label: Text('₹$v'),
                            selected: amount == v,
                            onSelected: (_) => setState(() => amount = v)))
                        .toList())
              else
                Card(
                    child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text('Total  ₹$fixed',
                            style: Theme.of(context).textTheme.headlineSmall))),
              const SizedBox(height: 16),
              TextFormField(
                  decoration: InputDecoration(labelText: l.donorName),
                  validator: (v) =>
                      (v ?? '').trim().length < 2 ? 'Enter a name' : null),
              TextFormField(
                  decoration: InputDecoration(labelText: l.optionalEmail)),
              TextFormField(
                  decoration: InputDecoration(labelText: l.optionalPhone)),
              const SizedBox(height: 16),
              Text(l.oneTime),
              const SizedBox(height: 16),
              FilledButton(
                  onPressed: () {
                    if (form.currentState!.validate()) {
                      context.push('/status/demo-local');
                    }
                  },
                  child: Text('${l.continuePayment} · ₹${fixed ?? amount}'))
            ])));
  }
}
