import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme/theme.dart';

class HomeScreen extends StatefulWidget {
  final bool signedIn;
  const HomeScreen({super.key, this.signedIn = false});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _slides;
  Timer? _slideTimer;
  int _activeSlide = 0;
  static const _slideAssets = [
    'assets/images/campus-slide.png',
    'assets/images/campus-slide2.png',
    'assets/images/campus-slide3.png',
    'assets/images/campus-slide4.png',
  ];

  @override
  void initState() {
    super.initState();
    _slides = PageController(initialPage: _slideAssets.length * 1000);
    _slideTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_slides.hasClients) return;
      _slides.nextPage(
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _slideTimer?.cancel();
    _slides.dispose();
    super.dispose();
  }

  void _contribute() => context.push('/contribute');

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: white,
        body: SafeArea(
            bottom: false,
            child: CustomScrollView(slivers: [
              SliverToBoxAdapter(child: _header(context)),
              SliverToBoxAdapter(
                  child: widget.signedIn
                      ? _SignedInContent(onContribute: _contribute)
                      : _GuestContent(
                          onWellwisher: () =>
                              context.push('/register/wellwisher'),
                          onAlumni: () => context.push('/register/alumni'),
                          onLogin: () => context.go('/?signedIn=true'))),
              const SliverToBoxAdapter(child: SizedBox(height: 18)),
            ])),
        bottomNavigationBar: _HomeBottomBar(onContribute: _contribute),
      );

  Widget _header(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 18),
        child: Column(children: [
          SizedBox(
              height: 200,
              child: PageView.builder(
                  controller: _slides,
                  onPageChanged: (i) =>
                      setState(() => _activeSlide = i % _slideAssets.length),
                  itemBuilder: (_, i) => ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(_slideAssets[i % _slideAssets.length],
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high)))),
          const SizedBox(height: 9),
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  _slideAssets.length,
                  (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: i == _activeSlide ? 22 : 8,
                      height: 6,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                          color: i == _activeSlide ? brand : mint,
                          borderRadius: BorderRadius.circular(99))))),
          const SizedBox(height: 14),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _HeaderAction(
                icon: Icons.mosque_outlined,
                label: 'About DIIA',
                onTap: () => context.push('/about')),
            _HeaderAction(
                icon: Icons.smart_display_outlined,
                label: 'Documentary',
                onTap: () => ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(const SnackBar(
                      content: Text('Working on it'),
                      behavior: SnackBarBehavior.floating))),
          ]),
        ]),
      );
}

class _HeaderAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _HeaderAction(
      {required this.icon, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => Material(
        color: white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                          color: Color(0x11032724),
                          blurRadius: 14,
                          offset: Offset(0, 5))
                    ]),
                child: Row(children: [
                  Icon(icon, size: 19, color: dark),
                  const SizedBox(width: 8),
                  Text(label,
                      style: const TextStyle(
                          color: darkGray,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(width: 5),
                  const Icon(Icons.chevron_right, size: 16, color: darkGray),
                ]))),
      );
}

class _GuestContent extends StatelessWidget {
  final VoidCallback onWellwisher, onAlumni, onLogin;
  const _GuestContent(
      {required this.onWellwisher,
      required this.onAlumni,
      required this.onLogin});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(children: [
          _WellwisherCard(onTap: onWellwisher),
          const SizedBox(height: 14),
          Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xffedf1f0)),
                  boxShadow: const [
                    BoxShadow(color: Color(0x0d032724), blurRadius: 10)
                  ]),
              child:
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text('If you’re already registered? ',
                    style: TextStyle(
                        color: darkGray,
                        fontSize: 12,
                        fontWeight: FontWeight.w700)),
                GestureDetector(
                    onTap: onLogin,
                    child: const Text('Login here',
                        style: TextStyle(
                            color: brand,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            decoration: TextDecoration.underline))),
              ])),
          const SizedBox(height: 14),
          _AlumniCard(onTap: onAlumni),
        ]),
      );
}

class _WellwisherCard extends StatelessWidget {
  final VoidCallback onTap;
  const _WellwisherCard({required this.onTap});
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        height: 190,
        padding: const EdgeInsets.all(18),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
            color: brand,
            borderRadius: BorderRadius.circular(30),
            image: const DecorationImage(
                image: AssetImage('assets/images/heart icons.png'),
                alignment: Alignment.centerRight,
                fit: BoxFit.contain,
                opacity: .12),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x29088f83),
                  blurRadius: 18,
                  offset: Offset(0, 8))
            ]),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('DARUL IRFAN ISLAMIC ACADEMY',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: white,
                  fontSize: 12,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          const Text('WELLWISHERS’\nCLUB',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: white,
                  fontSize: 30,
                  height: .96,
                  letterSpacing: -1,
                  fontWeight: FontWeight.w900)),
          const SizedBox(height: 14),
          FilledButton(
              style: FilledButton.styleFrom(
                  minimumSize: const Size(150, 38),
                  maximumSize: const Size(150, 38),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  backgroundColor: white,
                  foregroundColor: dark),
              onPressed: onTap,
              child: const Text('REGISTER HERE',
                  style: TextStyle(fontSize: 12, letterSpacing: 1.5))),
        ]),
      );
}

class _AlumniCard extends StatelessWidget {
  final VoidCallback onTap;
  const _AlumniCard({required this.onTap});
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        height: 126,
        padding: const EdgeInsets.fromLTRB(22, 19, 16, 15),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
            color: linkWater,
            borderRadius: BorderRadius.circular(28),
            image: const DecorationImage(
                image:
                    AssetImage('assets/images/Hand-drawn donation icons.png'),
                alignment: Alignment.centerRight,
                fit: BoxFit.contain,
                opacity: .08),
            border: Border.all(color: const Color(0xffe5ecea))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('ALUMNI\nCONTRIBUTION',
              style: TextStyle(
                  color: brand,
                  fontSize: 22,
                  height: .94,
                  letterSpacing: -.5,
                  fontWeight: FontWeight.w900)),
          const Spacer(),
          Align(
              alignment: Alignment.bottomRight,
              child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                      minimumSize: const Size(140, 36),
                      maximumSize: const Size(140, 36),
                      padding: const EdgeInsets.symmetric(horizontal: 8)),
                  onPressed: onTap,
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_forward, size: 17),
                  label: const Text('REGISTER HERE',
                      style: TextStyle(fontSize: 11)))),
        ]),
      );
}

class _SignedInContent extends StatelessWidget {
  final VoidCallback onContribute;
  const _SignedInContent({required this.onContribute});
  @override
  Widget build(BuildContext context) => Column(children: [
        Container(
            width: double.infinity,
            color: brand,
            padding: const EdgeInsets.symmetric(vertical: 11),
            child: const Column(children: [
              Text('Collected so far',
                  style: TextStyle(
                      color: white, fontSize: 13, fontWeight: FontWeight.w600)),
              SizedBox(height: 3),
              Text('₹2,50,00,000',
                  style: TextStyle(
                      color: white,
                      fontSize: 34,
                      height: 1,
                      letterSpacing: -1.5,
                      fontWeight: FontWeight.w900)),
            ])),
        const SizedBox(height: 14),
        const Text('Today’s Toppers',
            style: TextStyle(
                color: darkGray, fontSize: 15, fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Column(children: [
              _Topper(
                  name: 'Aarif Mohammed Abdul',
                  place: 'Kozhikode',
                  amount: '₹15,000'),
              _Topper(
                  name: 'Mohammed Abdul Rahman',
                  place: 'Malappuram',
                  amount: '₹8,250'),
              _Topper(
                  name: 'Zain Mohammed Abdul',
                  place: 'Wayanad',
                  amount: '₹7,600'),
            ])),
        const SizedBox(height: 12),
        const Text('Quick Pay',
            style: TextStyle(
                color: darkGray, fontSize: 13, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 2.65,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [313, 500, 786, 1000, 5000, 10000]
                    .map((a) => OutlinedButton(
                        onPressed: onContribute,
                        style: OutlinedButton.styleFrom(
                            foregroundColor: darkGray,
                            side: const BorderSide(color: Color(0xffdce4e2)),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(99))),
                        child: Text('₹${_formatAmount(a)}',
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w800))))
                    .toList())),
      ]);
  static String _formatAmount(int a) {
    if (a == 1000) return '1,000';
    if (a == 5000) return '5,000';
    if (a == 10000) return '10,000';
    return '$a';
  }
}

class _Topper extends StatelessWidget {
  final String name, place, amount;
  const _Topper(
      {required this.name, required this.place, required this.amount});
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xffdce4e2))),
        child: Row(children: [
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(name,
                    style: const TextStyle(
                        color: darkGray,
                        fontSize: 12,
                        fontWeight: FontWeight.w800)),
                Text(place,
                    style: const TextStyle(color: darkGray, fontSize: 10)),
              ])),
          Container(width: 1, height: 26, color: const Color(0xffcbd5d2)),
          const SizedBox(width: 10),
          Text(amount,
              style: const TextStyle(
                  color: brand, fontSize: 18, fontWeight: FontWeight.w900)),
        ]),
      );
}

class _HomeBottomBar extends StatefulWidget {
  final VoidCallback onContribute;
  const _HomeBottomBar({required this.onContribute});

  @override
  State<_HomeBottomBar> createState() => _HomeBottomBarState();
}

class _HomeBottomBarState extends State<_HomeBottomBar> {
  int _selected = 0;

  void _select(int index) => setState(() => _selected = index);

  void _drag(DragUpdateDetails details, double width) {
    final next = (details.localPosition.dx / (width / 3)).floor().clamp(0, 2);
    if (next != _selected) _select(next);
  }

  @override
  Widget build(BuildContext context) => Container(
        color: white,
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 6),
        child: SafeArea(
            top: false,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              FilledButton.icon(
                  style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(46),
                      maximumSize: const Size.fromHeight(46)),
                  onPressed: widget.onContribute,
                  icon: const Icon(Icons.volunteer_activism, size: 18),
                  label: const Text('Contribute Now')),
              const SizedBox(height: 8),
              LayoutBuilder(
                  builder: (context, constraints) => GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onHorizontalDragUpdate: (details) =>
                          _drag(details, constraints.maxWidth),
                      child: Container(
                          height: 62,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              color: white,
                              borderRadius: BorderRadius.circular(31),
                              border:
                                  Border.all(color: const Color(0xffe3e9e7)),
                              boxShadow: const [
                                BoxShadow(
                                    color: Color(0x18032724),
                                    blurRadius: 18,
                                    offset: Offset(0, 7))
                              ]),
                          child: Stack(children: [
                            AnimatedAlign(
                                alignment: Alignment(
                                    _selected == 0
                                        ? -1
                                        : _selected == 1
                                            ? 0
                                            : 1,
                                    0),
                                duration: const Duration(milliseconds: 260),
                                curve: Curves.easeOutCubic,
                                child: Container(
                                    width: (constraints.maxWidth - 12) / 3,
                                    decoration: BoxDecoration(
                                        color: mint,
                                        borderRadius:
                                            BorderRadius.circular(26)))),
                            Row(children: [
                              _NavItem(
                                  icon: Icons.home_rounded,
                                  label: 'Home',
                                  active: _selected == 0,
                                  onTap: () => _select(0)),
                              _NavItem(
                                  icon: Icons.layers_outlined,
                                  label: 'Contributions',
                                  active: _selected == 1,
                                  onTap: () => _select(1)),
                              _NavItem(
                                  icon: Icons.person_outline,
                                  label: 'Account',
                                  active: _selected == 2,
                                  onTap: () => _select(2)),
                            ])
                          ])))),
            ])),
      );
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Expanded(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: active ? dark : darkGray),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  color: active ? dark : darkGray,
                  fontSize: 10,
                  fontWeight: active ? FontWeight.w900 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
}
