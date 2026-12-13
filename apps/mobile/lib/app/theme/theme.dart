import 'package:material_ui/material_ui.dart';

// Brand system from the approved Typography & Color reference.
const brand = Color(0xff088f83);
const dark = Color(0xff032724);
const white = Color(0xffffffff);
const linkWater = Color(0xfff5f5f5);
const darkGray = Color(0xff212529);

// Compatibility aliases used by existing screens.
const ink = dark;
const teal = brand;
const mint = Color(0xffdcefeb);
const cream = linkWater;

const _typeface = 'sans-serif';

final appTheme = ThemeData(
  useMaterial3: true,
  fontFamily: _typeface,
  fontFamilyFallback: const ['Arial'],
  scaffoldBackgroundColor: linkWater,
  colorScheme: ColorScheme.fromSeed(
    seedColor: brand,
    brightness: Brightness.light,
  ).copyWith(
    primary: brand,
    onPrimary: white,
    secondary: dark,
    onSecondary: white,
    surface: white,
    onSurface: darkGray,
    outline: const Color(0xffd8dfde),
  ),
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      color: dark,
      fontSize: 54,
      height: .92,
      letterSpacing: -2.2,
      fontWeight: FontWeight.w900,
    ),
    displaySmall: TextStyle(
      color: dark,
      fontSize: 36,
      height: .96,
      letterSpacing: -1.2,
      fontWeight: FontWeight.w900,
    ),
    headlineMedium: TextStyle(
      color: dark,
      fontSize: 28,
      height: 1,
      letterSpacing: -.7,
      fontWeight: FontWeight.w800,
    ),
    titleLarge: TextStyle(
      color: darkGray,
      fontSize: 20,
      height: 1.1,
      letterSpacing: -.25,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: TextStyle(
      color: darkGray,
      fontSize: 16,
      fontWeight: FontWeight.w700,
    ),
    bodyLarge: TextStyle(
      color: darkGray,
      fontSize: 16,
      height: 1.45,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      color: darkGray,
      fontSize: 14,
      height: 1.45,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontSize: 15,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: linkWater,
    foregroundColor: dark,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    centerTitle: false,
    titleTextStyle: TextStyle(
      color: dark,
      fontSize: 22,
      letterSpacing: -.4,
      fontWeight: FontWeight.w800,
    ),
  ),
  navigationBarTheme: const NavigationBarThemeData(
    backgroundColor: white,
    indicatorColor: mint,
    labelTextStyle: WidgetStatePropertyAll(
      TextStyle(color: darkGray, fontWeight: FontWeight.w700),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
    labelStyle: const TextStyle(color: darkGray),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: brand, width: 1.5),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xffd8dfde)),
    ),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(54),
      backgroundColor: brand,
      foregroundColor: white,
      disabledBackgroundColor: const Color(0xffa7cbc7),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: const TextStyle(
        fontSize: 16,
        letterSpacing: -.1,
        fontWeight: FontWeight.w800,
      ),
    ),
  ),
  cardTheme: CardThemeData(
    elevation: 0,
    margin: EdgeInsets.zero,
    color: white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  ),
  dividerTheme: const DividerThemeData(color: Color(0xffd8dfde)),
);
