import 'package:material_ui/material_ui.dart';

const ink = Color(0xff103936),
    teal = Color(0xff078f82),
    mint = Color(0xffdff5ef),
    cream = Color(0xfffffbf3),
    sun = Color(0xffffcf3f);
final appTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: teal),
    useMaterial3: true,
    scaffoldBackgroundColor: cream,
    fontFamily: 'Arial',
    textTheme: const TextTheme(
        displaySmall:
            TextStyle(fontWeight: FontWeight.w900, color: ink, height: .98),
        headlineMedium: TextStyle(fontWeight: FontWeight.w900, color: ink),
        titleLarge: TextStyle(fontWeight: FontWeight.w800, color: ink),
        bodyLarge: TextStyle(color: Color(0xff56706d), height: 1.45)),
    inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xffd7e3df)))),
    filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(54),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            textStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w800))),
    cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: Colors.white,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))));
