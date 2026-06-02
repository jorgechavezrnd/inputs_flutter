import 'package:flutter/material.dart';

MaterialColor generateMaterialColor(Color color) {
  final int r = (color.r * 255.0).round().clamp(0, 255);
  final int g = (color.g * 255.0).round().clamp(0, 255);
  final int b = (color.b * 255.0).round().clamp(0, 255);
  final Map<int, Color> swatch = {};

  for (int i = 0; i < 10; i++) {
    final int key = (i == 0) ? 50 : i * 100;

    final opacity = (0.1 * i) + 0.1;

    swatch[key] = Color.fromRGBO(
      r,
      g,
      b,
      opacity
    );
  }

  return MaterialColor(color.toARGB32(), swatch);
}
