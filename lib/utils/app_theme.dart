import 'package:flutter/material.dart';

ThemeData getThemeData(BuildContext context) {
  return ThemeData(
    colorScheme: const ColorScheme.light(
      primary: Color.fromARGB(255, 13, 56, 247),
    ),
    hintColor: Colors.black,
    inputDecorationTheme: const InputDecorationTheme(
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: 2,
          color: Colors.amber,
        ),
      ),
      disabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: 2,
          color: Colors.black12,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(width: 2),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.all(
        Colors.pinkAccent,
      ),
      checkColor: WidgetStateProperty.all(
        Colors.white,
      ),
      overlayColor: WidgetStateProperty.all(
        Colors.blueGrey.withValues(alpha: 0.2),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(15),
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.all(
        Colors.pinkAccent,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(
        Colors.amber
      ),
      trackColor: WidgetStateProperty.all(
        Colors.amber.shade900,
      ),
    ),
    sliderTheme: SliderThemeData(
      trackHeight: 15,
      activeTrackColor: Colors.pinkAccent,
      thumbColor: Colors.pink,
      overlayColor: Colors.pink.withValues(alpha: 0.1),
      valueIndicatorColor: Colors.redAccent,
      inactiveTrackColor: Colors.pinkAccent.withValues(alpha: 0.2),
      inactiveTickMarkColor: Colors.white54,
      thumbShape: const RoundSliderThumbShape(
        enabledThumbRadius: 15,
      ),
    ),
  );
}
