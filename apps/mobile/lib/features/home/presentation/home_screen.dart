import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme/theme.dart';

class HomeScreen extends StatelessWidget {
  final bool signedIn;
  const HomeScreen({super.key, this.signedIn = false});
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
          backgroundColor: cream,
          title: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Darul Irfan',
                    style: TextStyle(fontWeight: FontWeight.w900, color: ink)),
                Text('Pandikkad, Kerala',
                    style: TextStyle(fontSize: 11, color: Color(0xff71827f)))
              ]),
          actions: [
            IconButton(
                onPressed: () => context.go('/welcome'),
                icon: Icon(signedIn
                    ? Icons.notifications_none_rounded
                    : Icons.login_rounded))
          ]),
      bottomNavigationBar: NavigationBar(selectedIndex: 0, destinations: const [
        NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
        NavigationDestination(
            icon: Icon(Icons.layers_outlined), label: 'Contributions'),
        NavigationDestination(
            icon: Icon(Icons.person_outline_rounded), label: 'Account')
      ]),
      body: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          children: [
            const _CampusCard(),
            const SizedBox(height: 18),
            if (signedIn) ..._signedIn(context) else ..._guest(context)
          ]));
  List<Widget> _signedIn(BuildContext context) => [
        Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
                color: teal, borderRadius: BorderRadius.circular(26)),
            child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('COLLECTED SO FAR',
                      style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1)),
                  SizedBox(height: 8),
                  Text('₹2,50,00,000',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.w900)),
                  Text('Together, we are building brighter futures.',
                      style: TextStyle(color: Colors.white70))
                ])),
        const SizedBox(height: 22),
        const _Title('Today’s community leaders'),
        const SizedBox(height: 10),
        ...[
          ('Arif Mohammed Abdul', '₹15,000'),
          ('Mohammed Abdul Rahman', '₹8,250'),
          ('Zain Mohammed Abdul', '₹7,600')
        ].map((v) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
                title: Text(v.$1,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                trailing: Text(v.$2,
                    style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: teal,
                        fontSize: 18))))),
        const SizedBox(height: 16),
        const _Title('Quick contribution'),
        const SizedBox(height: 10),
        Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [313, 500, 786, 1000, 5000, 10000]
                .map((v) => ActionChip(
                    label: Text('₹$v'),
                    onPressed: () => context.push('/contribute')))
                .toList()),
        const SizedBox(height: 18),
        FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: sun, foregroundColor: ink),
            onPressed: () => context.push('/contribute'),
            child: const Text('Contribute now'))
      ];
  List<Widget> _guest(BuildContext context) => [
        const Text('A place to belong.\nA future to build.',
            style: TextStyle(
                fontSize: 31,
                height: 1.02,
                fontWeight: FontWeight.w900,
                color: ink)),
        const SizedBox(height: 8),
        const Text(
            'Choose the community that fits your relationship with Darul Irfan.',
            style: TextStyle(color: Color(0xff647a77), height: 1.4)),
        const SizedBox(height: 18),
        _JoinCard(
            'Wellwishers’ Club',
            'Support education through a flexible recurring contribution.',
            Icons.volunteer_activism_rounded,
            () => context.push('/register/wellwisher')),
        const SizedBox(height: 12),
        _JoinCard(
            'Alumni Circle',
            'Reconnect with your campus and give back with purpose.',
            Icons.school_rounded,
            () => context.push('/register/alumni')),
        const SizedBox(height: 12),
        TextButton(
            onPressed: () => context.go('/?signedIn=true'),
            child: const Text('Already registered? Log in')),
        FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: sun, foregroundColor: ink),
            onPressed: () => context.push('/contribute'),
            child: const Text('Make a guest contribution'))
      ];
}

class _CampusCard extends StatelessWidget {
  const _CampusCard();

  @override
  Widget build(BuildContext context) => Container(
        height: 190,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color(0xffbfe8df),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Stack(
          children: [
            const Align(
              alignment: Alignment.bottomRight,
              child:
                  Icon(Icons.mosque_rounded, size: 130, color: Colors.white70),
            ),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ESTD. 2014',
                    style: TextStyle(color: ink, fontWeight: FontWeight.w700)),
                Spacer(),
                Text('Darul Irfan\nMain Campus',
                    style: TextStyle(
                        fontSize: 31,
                        height: .92,
                        fontWeight: FontWeight.w900,
                        color: ink)),
                SizedBox(height: 5),
                Text('240 students · one shared mission',
                    style: TextStyle(color: ink)),
              ],
            ),
          ],
        ),
      );
}

class _Title extends StatelessWidget {
  final String text;
  const _Title(this.text);
  @override
  Widget build(BuildContext context) =>
      Text(text, style: Theme.of(context).textTheme.titleLarge);
}

class _JoinCard extends StatelessWidget {
  final String title, copy;
  final IconData icon;
  final VoidCallback tap;
  const _JoinCard(this.title, this.copy, this.icon, this.tap);
  @override
  Widget build(BuildContext context) => Card(
      child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: tap,
          child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                        color: mint, borderRadius: BorderRadius.circular(16)),
                    child: Icon(icon, color: teal)),
                const SizedBox(width: 15),
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(title,
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(copy,
                          style: const TextStyle(color: Color(0xff647a77)))
                    ])),
                const Icon(Icons.arrow_forward_rounded, color: teal)
              ]))));
}
