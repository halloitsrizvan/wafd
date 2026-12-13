import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme/theme.dart';

class RegistrationScreen extends StatefulWidget {
  final String role;
  const RegistrationScreen({super.key, required this.role});
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final form = GlobalKey<FormState>();
  int? amount;
  String interval = 'Monthly';
  bool autopay = false;
  bool get alumni => widget.role == 'alumni';
  @override
  Widget build(BuildContext context) {
    final amounts =
        alumni ? [500, 1000, 3000, 5000] : [150, 300, 500, 750, 1000];
    return Scaffold(
        appBar: AppBar(
            title: Text(
                alumni ? 'Join the Alumni Circle' : 'Join Wellwishers’ Club')),
        body: Form(
            key: form,
            child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                children: [
                  Text(
                      alumni
                          ? 'Give back to the place that shaped you.'
                          : 'Turn a small habit into lasting impact.',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  const Text(
                      'Start with your contribution preference. You can review everything before payment.',
                      style: TextStyle(color: Color(0xff607471), height: 1.4)),
                  const SizedBox(height: 24),
                  const Text('1  Contribution plan',
                      style:
                          TextStyle(fontWeight: FontWeight.w900, color: teal)),
                  const SizedBox(height: 12),
                  Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: amounts
                          .map((v) => ChoiceChip(
                              label: Text('₹$v'),
                              selected: amount == v,
                              onSelected: (_) => setState(() => amount = v)))
                          .toList()),
                  const SizedBox(height: 14),
                  SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'Weekly', label: Text('Weekly')),
                        ButtonSegment(value: 'Monthly', label: Text('Monthly')),
                        ButtonSegment(value: 'Yearly', label: Text('Yearly'))
                      ],
                      selected: {
                        interval
                      },
                      onSelectionChanged: (v) =>
                          setState(() => interval = v.first)),
                  SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Enable AutoPay'),
                      subtitle: const Text('You can pause or cancel later.'),
                      value: autopay,
                      onChanged: (v) => setState(() => autopay = v)),
                  const Divider(height: 32),
                  const Text('2  Your details',
                      style:
                          TextStyle(fontWeight: FontWeight.w900, color: teal)),
                  const SizedBox(height: 12),
                  _field('Full name *'),
                  const SizedBox(height: 10),
                  _field('Mobile number *', phone: true),
                  const SizedBox(height: 10),
                  _field('Place *'),
                  const SizedBox(height: 10),
                  if (alumni) ...[
                    _field('College *'),
                    const SizedBox(height: 10),
                    Row(children: [
                      Expanded(child: _field('P.G. admission no.')),
                      const SizedBox(width: 10),
                      Expanded(child: _field('DH batch *'))
                    ])
                  ] else ...[
                    _field('House name *'),
                    const SizedBox(height: 10),
                    _field('Panchayat / Municipality *'),
                    const SizedBox(height: 10),
                    _field('Mahallu (optional)')
                  ],
                  const SizedBox(height: 24),
                  FilledButton(
                      onPressed: amount == null
                          ? null
                          : () {
                              if (form.currentState!.validate()) {
                                context.push('/contribute');
                              }
                            },
                      child: Text(amount == null
                          ? 'Select an amount to continue'
                          : 'Review contribution · ₹$amount')),
                  const SizedBox(height: 10),
                  const Text(
                      'Payment is completed securely on the next step. Registration does not charge you.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Color(0xff71827f)))
                ])));
  }

  Widget _field(String label, {bool phone = false}) => TextFormField(
      keyboardType: phone ? TextInputType.phone : TextInputType.text,
      decoration: InputDecoration(labelText: label),
      validator: label.contains('*')
          ? (v) => (v ?? '').trim().isEmpty ? 'Required' : null
          : null);
}
