import 'package:material_ui/material_ui.dart';
import 'package:darul_irfan_contributions/l10n/app_localizations.dart';

class StatusScreen extends StatefulWidget {
  final String id;
  const StatusScreen({super.key, required this.id});
  @override
  State<StatusScreen> createState() => _State();
}

class _State extends State<StatusScreen> {
  bool confirmed = false;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
        appBar: AppBar(title: const Text('Payment status')),
        body: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
                child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Icon(confirmed ? Icons.verified : Icons.schedule,
                              size: 58,
                              color: confirmed ? Colors.teal : Colors.amber),
                          Text(
                              confirmed
                                  ? l.paymentCaptured
                                  : l.paymentIncomplete,
                              textAlign: TextAlign.center,
                              style:
                                  Theme.of(context).textTheme.headlineMedium),
                          const SizedBox(height: 12),
                          Text(
                              confirmed
                                  ? 'Demo contribution confirmed. This is not proof of a real payment.'
                                  : 'If status is uncertain, wait for verification before trying again.',
                              textAlign: TextAlign.center),
                          const SizedBox(height: 20),
                          if (!confirmed)
                            FilledButton(
                                onPressed: () =>
                                    setState(() => confirmed = true),
                                child: const Text('Complete demo payment'))
                        ])))));
  }
}
