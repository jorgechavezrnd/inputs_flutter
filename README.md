# Inputs

A Flutter project built as part of the "Flutter Desde Cero" clean architecture learning path.

## TextField

This first example uses a `TextField` in the `AppBar` to filter a list of countries as the user types.

```dart
appBar: AppBar(
	title: TextField(
		onChanged: (text) {
			_query = text;
			setState(() {});
		},
	),
),
```

## Keyboard Dismiss With FocusScope

In `main.dart`, the app is wrapped with a `GestureDetector`. When you tap outside an input, it checks the current focused widget with `FocusScope.of(context)` and calls `unfocus()` to close the keyboard.

```dart
return GestureDetector(
	onTap: () {
		final focus = FocusScope.of(context);
		final focusedChild = focus.focusedChild;
		if (focusedChild != null && !focusedChild.hasPrimaryFocus) {
			focusedChild.unfocus();
		}
	},
	child: MaterialApp(
		title: 'Flutter Demo',
		theme: ThemeData(
			primarySwatch: Colors.blue,
		),
		home: const HomePage(),
		routes: appRoutes,
	),
);
```

## Generate MaterialColor Function

The `generateMaterialColor` function converts a base `Color` into a `MaterialColor` swatch that can be used in `primarySwatch`.

How it works:

- Reads the RGB channels from the base color.
- Builds swatch keys `50`, `100`, `200`, ..., `900`.
- Creates each tone with the same RGB and different opacity values.
- Returns a `MaterialColor` using `color.toARGB32()` as the main value.

```dart
import 'package:flutter/material.dart';
import 'package:inputs/utils/material_color_generator.dart';

void exampleTheme() {
	final Color baseColor = const Color(0xFF4CAF50); // Green 500
	final MaterialColor greenSwatch = generateMaterialColor(baseColor);

	final theme = ThemeData(
		primarySwatch: greenSwatch,
	);

	// Example shades from the generated swatch.
	final light = greenSwatch[100];
	final medium = greenSwatch[500];
	final dark = greenSwatch[900];
}
```

Usage in `main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:inputs/app_routes.dart';
import 'package:inputs/utils/material_color_generator.dart';

class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			title: 'Flutter Demo',
			theme: ThemeData(
				colorScheme: ColorScheme.fromSeed(
					seedColor: generateMaterialColor(
						const Color(0xFF00C853),
					),
				),
			),
			home: const HomePage(),
			routes: appRoutes,
		);
	}
}
```

## Resources

- [Flutter desde Cero: Guía Completa Arquitectura Limpia](https://www.udemy.com/course/flutter-desde-cero-darwin-morocho/) - A comprehensive Flutter course by Darwin Morocho that covers clean architecture principles and modern Flutter development practices. This project is developed as part of this learning course.
- [Material Widgets Catalog](https://docs.flutter.dev/ui/widgets/material) - Official Flutter documentation for Material Design widgets, components, and usage examples.
- [Material Colors](https://materialui.co/colors/) - Color palette reference you can use to choose Material color options for the `primarySwatch` field.
