import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme/theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
            child: Column(
              children: [
                const Spacer(flex: 2),
                const _ImpactMosaic(),
                const SizedBox(height: 38),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: white,
                    border: Border.all(color: const Color(0xffd8dfde)),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Give or Rise Funds',
                    style: TextStyle(
                      color: darkGray,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'Fund a Better\nTomorrow',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: dark,
                        fontSize: 46,
                        height: .96,
                        letterSpacing: -1.8,
                      ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Make a real difference with Wafd.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: darkGray,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(flex: 3),
                FilledButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Get Started'),
                ),
              ],
            ),
          ),
        ),
      );
}

class _ImpactMosaic extends StatelessWidget {
  const _ImpactMosaic();

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 276,
        height: 292,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                const _PhotoTile(
                  asset: 'assets/images/campus-assembly.png',
                  width: 132,
                  height: 190,
                  alignment: Alignment.centerLeft,
                ),
                const SizedBox(height: 10),
                const _AssetTile(
                  asset: 'assets/images/Hand-drawn donation icons.png',
                  width: 132,
                  height: 92,
                  background: mint,
                  padding: 12,
                ),
              ],
            ),
            const SizedBox(width: 10),
            Column(
              children: [
                const _AssetTile(
                  asset: 'assets/images/heart icons.png',
                  width: 134,
                  height: 122,
                  background: linkWater,
                ),
                const SizedBox(height: 10),
                const _PhotoTile(
                  asset: 'assets/images/campus-group.png',
                  width: 134,
                  height: 160,
                  alignment: Alignment.center,
                ),
              ],
            ),
          ],
        ),
      );
}

class _PhotoTile extends StatelessWidget {
  final String asset;
  final double width;
  final double height;
  final Alignment alignment;

  const _PhotoTile({
    required this.asset,
    required this.width,
    required this.height,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Image.asset(
          asset,
          width: width,
          height: height,
          fit: BoxFit.cover,
          alignment: alignment,
          filterQuality: FilterQuality.high,
        ),
      );
}

class _AssetTile extends StatelessWidget {
  final String asset;
  final double width;
  final double height;
  final Color background;
  final double padding;

  const _AssetTile({
    required this.asset,
    required this.width,
    required this.height,
    required this.background,
    this.padding = 22,
  });

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0xffd8dfde)),
        ),
        child: Padding(
          padding: EdgeInsets.all(padding),
          child: Image.asset(
            asset,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
          ),
        ),
      );
}
