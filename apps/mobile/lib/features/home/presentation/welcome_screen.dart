import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme/theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 18),
            child: Column(children: [
              const Spacer(),
              const Text('Darul Irfan',
                  style: TextStyle(
                      fontSize: 36, fontWeight: FontWeight.w900, color: ink)),
              const Text('Islamic Academy · Pandikkad',
                  style: TextStyle(color: Color(0xff56706d))),
              const SizedBox(height: 34),
              const _Mosaic(),
              const SizedBox(height: 34),
              Text('Small contributions.\nBrighter futures.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 35)),
              const SizedBox(height: 12),
              const Text(
                  'Join a community making education possible, one thoughtful contribution at a time.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xff657a78), height: 1.4)),
              const Spacer(),
              FilledButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Get started  →')),
              const SizedBox(height: 6),
              TextButton(
                  onPressed: () => context.go('/?signedIn=true'),
                  child: const Text('Already registered?  Log in')),
              OutlinedButton(
                  style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16))),
                  onPressed: () => context.go('/'),
                  child: const Text('Continue as guest')),
            ]),
          ),
        ),
      );
}

class _Mosaic extends StatelessWidget {
  const _Mosaic();
  @override
  Widget build(BuildContext context) => SizedBox(
        height: 245,
        child: GridView.count(
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          children: const [
            _Tile(Icons.menu_book_rounded, Color(0xffdff5ef)),
            _Tile(Icons.volunteer_activism_rounded, Color(0xfffff0d9)),
            _Tile(Icons.mosque_rounded, Color(0xffbde8df)),
            _Tile(Icons.eco_rounded, Color(0xffe7f5dc)),
          ],
        ),
      );
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _Tile(this.icon, this.color);
  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(28)),
        child: Icon(icon, size: 68, color: teal),
      );
}
