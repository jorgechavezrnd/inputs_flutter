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

## Resources

- [Flutter desde Cero: Guía Completa Arquitectura Limpia](https://www.udemy.com/course/flutter-desde-cero-darwin-morocho/) - A comprehensive Flutter course by Darwin Morocho that covers clean architecture principles and modern Flutter development practices. This project is developed as part of this learning course.
- [Material Widgets Catalog](https://docs.flutter.dev/ui/widgets/material) - Official Flutter documentation for Material Design widgets, components, and usage examples.
