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

## Keyboard Types and TextInputAction

Different `keyboardType` options can be configured on TextFields to show specialized keyboards on mobile devices. The `textInputAction` property controls what appears on the keyboard's action button (e.g., "Next", "Search", "Done").

### How textInputAction Works

`textInputAction` defines the action button behavior:
- `TextInputAction.next` — Shows "Next" button; typically used to move to the next field.
- `TextInputAction.search` — Shows "Search" button; often triggers a search or submit action via `onSubmitted`.
- `TextInputAction.done` — Shows "Done" button; indicates the last or final input.

You can respond to the action using the `onSubmitted` callback:

```dart
TextField(
  textInputAction: TextInputAction.search,
  onSubmitted: (value) {
    print('Search triggered: $value');
  },
)
```

### Example: Different Keyboard Types

```dart
class KeyboardTypesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.all(25),
        children: [
          // Email keyboard
          const TextField(
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              label: Text('Email'),
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 20),
          // Phone keyboard
          const TextField(
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              label: Text('Phone'),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          // Decimal number keyboard
          const TextField(
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              label: Text('Price'),
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 20),
          // Name with search action
          TextField(
            autocorrect: false,
            enableSuggestions: false,
            keyboardType: TextInputType.name,
            decoration: const InputDecoration(
              label: Text('Name'),
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (_) {
              print('✅ Search action triggered');
            },
          ),
        ],
      ),
    );
  }
}
```

## App Theme Function and InputDecoration Override

The app theme is centralized in `app_theme.dart` using `getThemeData`, and then applied globally from `main.dart`. This keeps style definitions in one place and makes it easier to maintain consistent input styles.

### Theme Function in app_theme.dart

```dart
import 'package:flutter/material.dart';
import 'package:inputs/utils/material_color_generator.dart';

ThemeData getThemeData(BuildContext context) {
  return ThemeData(
    primarySwatch: generateMaterialColor(
      const Color(0xFF00C853),
    ),
    colorScheme: const ColorScheme.light(
      primary: Colors.red,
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
  );
}
```

### How It Is Used in main.dart

```dart
import 'package:flutter/material.dart';
import 'package:inputs/app_routes.dart';
import 'package:inputs/utils/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: getThemeData(context),
      home: const HomePage(),
      routes: appRoutes,
    );
  }
}
```

### Overriding InputDecoration in keyboard_types_page.dart

Global `inputDecorationTheme` is applied by default, but you can override a field style locally by defining `decoration` in a specific TextField.

```dart
TextField(
  autocorrect: false,
  enableSuggestions: false,
  keyboardType: TextInputType.name,
  decoration: const InputDecoration(
    label: Text('Name'),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 1),
    ),
  ),
  textInputAction: TextInputAction.search,
  onSubmitted: (_) {
    print('✅');
  },
)
```

## Resources

- [Flutter desde Cero: Guía Completa Arquitectura Limpia](https://www.udemy.com/course/flutter-desde-cero-darwin-morocho/) - A comprehensive Flutter course by Darwin Morocho that covers clean architecture principles and modern Flutter development practices. This project is developed as part of this learning course.
- [Material Widgets Catalog](https://docs.flutter.dev/ui/widgets/material) - Official Flutter documentation for Material Design widgets, components, and usage examples.
- [Material Colors](https://materialui.co/colors/) - Color palette reference you can use to choose Material color options for the `primarySwatch` field.
