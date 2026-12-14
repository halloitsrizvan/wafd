import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/theme.dart';

class RegistrationScreen extends StatefulWidget {
  final String role;

  const RegistrationScreen({super.key, required this.role});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _customAmount = TextEditingController();
  final _amountFocus = FocusNode();

  int? _amount;
  String _interval = 'Monthly';
  String _region = 'Kerala';
  bool _isCustomAmount = false;
  bool _autopay = false;

  bool get _isAlumni => widget.role == 'alumni';

  List<int> get _amounts =>
      _isAlumni ? [500, 1000, 3000, 5000] : [150, 300, 500, 750, 1000];

  bool get _hasValidAmount =>
      (int.tryParse(_customAmount.text.trim()) ?? 0) > 0;

  @override
  void dispose() {
    _customAmount.dispose();
    _amountFocus.dispose();
    super.dispose();
  }

  void _selectAmount(int value) {
    setState(() {
      _amount = value;
      _isCustomAmount = false;
      _customAmount.text = '$value';
    });
  }

  void _enterCustomAmount() {
    setState(() {
      _isCustomAmount = true;
      _amount = null;
      _customAmount.clear();
    });
    _amountFocus.requestFocus();
  }

  void _continue() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.push('/contribute');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: white,
        appBar: AppBar(
          backgroundColor: white,
          title: Text(
            _isAlumni
                ? 'Alumni Registration'
                : 'Wellwishers\u2019 Registration',
          ),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
            children: [
              const _SectionTitle('Contribution'),
              const SizedBox(height: 12),
              TextFormField(
                controller: _customAmount,
                focusNode: _amountFocus,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: dark,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
                decoration: const InputDecoration(
                  hintText: 'Amount',
                  prefixText: '\u20B9  ',
                ),
                onChanged: (_) => setState(() {
                  _amount = null;
                  _isCustomAmount = true;
                }),
                validator: (value) {
                  final parsed = int.tryParse((value ?? '').trim());
                  return parsed == null || parsed <= 0
                      ? 'Enter a valid amount'
                      : null;
                },
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _amounts.length + 1,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 2.35,
                ),
                itemBuilder: (_, index) {
                  final custom = index == _amounts.length;
                  final selected = custom
                      ? _isCustomAmount
                      : !_isCustomAmount && _amount == _amounts[index];
                  return _OptionTile(
                    label: custom
                        ? 'Other'
                        : '\u20B9${_formatAmount(_amounts[index])}',
                    selected: selected,
                    onTap: () => custom
                        ? _enterCustomAmount()
                        : _selectAmount(_amounts[index]),
                  );
                },
              ),
              const SizedBox(height: 18),
              const Text(
                'Frequency',
                style: TextStyle(
                  color: darkGray,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 9),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ['Daily', 'Weekly', 'Monthly', 'Yearly']
                    .map(
                      (value) => ChoiceChip(
                        label: Text(value),
                        selected: _interval == value,
                        showCheckmark: false,
                        onSelected: (_) => setState(() => _interval = value),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 8),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'AutoPay',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                value: _autopay,
                onChanged: (value) => setState(() => _autopay = value),
              ),
              const Divider(height: 28),
              const _SectionTitle('Your details'),
              const SizedBox(height: 12),
              _field('Full name'),
              const SizedBox(height: 10),
              _field('Mobile number', phone: true, prefix: '+91'),
              const SizedBox(height: 10),
              _field('Place'),
              const SizedBox(height: 10),
              if (_isAlumni) ...[
                _field('College'),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _field('P.G. admission no.', required: false),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: _field('DH batch')),
                  ],
                ),
              ] else ...[
                _field('House name'),
                const SizedBox(height: 10),
                _field('Volunteer', required: false),
                const SizedBox(height: 14),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'Kerala', label: Text('Kerala')),
                    ButtonSegment(value: 'Others', label: Text('Others')),
                  ],
                  selected: {_region},
                  showSelectedIcon: false,
                  onSelectionChanged: (value) =>
                      setState(() => _region = value.first),
                ),
                const SizedBox(height: 14),
                if (_region == 'Kerala') ...[
                  _field('Panchayat / Municipality'),
                  const SizedBox(height: 10),
                  _field('Mahallu', required: false),
                  const SizedBox(height: 10),
                  _field('Post'),
                ],
              ],
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _hasValidAmount ? _continue : null,
                child: const Text('Continue'),
              ),
            ],
          ),
        ),
      );

  Widget _field(
    String label, {
    bool phone = false,
    bool required = true,
    String? prefix,
  }) =>
      TextFormField(
        keyboardType: phone ? TextInputType.phone : TextInputType.text,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(
          labelText: label,
          prefixText: prefix == null ? null : '$prefix  ',
        ),
        validator: required
            ? (value) => (value ?? '').trim().isEmpty ? 'Required' : null
            : null,
      );

  static String _formatAmount(int value) {
    if (value == 1000) return '1,000';
    if (value == 3000) return '3,000';
    if (value == 5000) return '5,000';
    return '$value';
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) => Text(
        title,
        style: const TextStyle(
          color: dark,
          fontSize: 20,
          fontWeight: FontWeight.w900,
        ),
      );
}

class _OptionTile extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _OptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Material(
        color: selected ? mint : white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: selected ? brand : const Color(0xffd8dfde),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: selected ? dark : darkGray,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      );
}
