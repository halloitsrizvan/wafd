import 'package:material_ui/material_ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('About & contact')),
      body: const Padding(
          padding: EdgeInsets.all(20),
          child: Text(
              'Darul Irfan Islamic Academy\nPandikkad, Kerala, India\n\nVerified contact details have not yet been configured. Visit https://darulirfan.co.in.')));
}
