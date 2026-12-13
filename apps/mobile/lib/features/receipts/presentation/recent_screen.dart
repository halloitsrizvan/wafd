import 'package:material_ui/material_ui.dart';

class RecentScreen extends StatelessWidget {
  const RecentScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Recent on this device')),
      body: const Center(
          child: Padding(
              padding: EdgeInsets.all(30),
              child: Text(
                  'No contributions started on this device yet. This history is device-local and does not sync across devices.',
                  textAlign: TextAlign.center))));
}
