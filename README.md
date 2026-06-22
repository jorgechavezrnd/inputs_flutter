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

## TextEditingController Example

In `text_field_page.dart`, a `TextEditingController` is used to read, update, and clear the search text. This gives direct control of the TextField value and allows features like setting an initial query and clearing input from a button.

```dart
class _TextFieldPageState extends State<TextFieldPage> {
  final _textEditingController = TextEditingController();
  late final List<Country> _countries;

  @override
  void initState() {
    super.initState();
    _countries = countries.map((e) => Country.fromJson(e)).toList();
    _textEditingController.text = 'Ec';
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _textEditingController.text;
    final filteredList = query.isEmpty
        ? _countries
        : _countries
            .where((e) => e.name.toLowerCase().contains(query.toLowerCase()))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _textEditingController,
          onChanged: (_) {
            setState(() {});
          },
          decoration: InputDecoration(
            hintText: 'Search ...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              onPressed: () {
                _textEditingController.text = '';
                FocusScope.of(context).unfocus();
              },
              icon: const Icon(Icons.clear),
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: filteredList.length,
        itemBuilder: (_, index) => ListTile(
          title: Text(filteredList[index].name),
        ),
      ),
    );
  }
}
```

## Input Formatters Example

In `text_field_page.dart`, `inputFormatters` are used to control which characters are allowed while typing in the search TextField.

This example uses `FilteringTextInputFormatter.allow` with a regular expression so the input accepts only letters (`A-Z` and `a-z`) and blocks numbers or special characters.

```dart
import 'package:flutter/services.dart';

TextField(
  controller: _textEditingController,
  inputFormatters: [
    FilteringTextInputFormatter.allow(
      RegExp(r'([A-Z]|[a-z])'),
    ),
  ],
  onChanged: (_) {
    setState(() {});
  },
)
```

## Custom Input Formatter Example

In `capitalize_input_formatter.dart`, a custom formatter called `CapitalizeInputFormatter` is implemented to automatically capitalize the first character while the user types.

```dart
import 'package:flutter/services.dart';

class CapitalizeInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(_, TextEditingValue newValue) {
    final text = newValue.text.trim();

    if (text.isEmpty) {
      return newValue;
    }

    final newText = '${text[0].toUpperCase()}${text.substring(1, text.length)}';

    return newValue.copyWith(
      text: newText,
      selection: TextSelection(
        baseOffset: newText.length,
        extentOffset: newText.length,
      ),
      composing: TextRange(
        start: 0,
        end: newText.length,
      ),
    );
  }
}
```

This formatter is used in `text_field_page.dart` together with `FilteringTextInputFormatter`:

```dart
import 'package:flutter/services.dart';
import 'package:inputs/utils/capitalize_input_formatter.dart';

TextField(
  controller: _textEditingController,
  inputFormatters: [
    FilteringTextInputFormatter.allow(
      RegExp(r'[a-zA-Z\s]*$'),
    ),
    CapitalizeInputFormatter(),
  ],
  onChanged: (_) {
    setState(() {});
  },
)
```

## CheckBox Example

In `check_box_page.dart`, a `Checkbox` is used together with a local boolean state (`_checked`) to control whether a button is enabled.

The `onChanged` callback updates state with `setState`, and the `MaterialButton` uses `_checked ? () {} : null` so the button stays disabled until the user accepts the checkbox.

```dart
class _CheckBoxPageState extends State<CheckBoxPage> {
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Checkbox(
                value: _checked,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _checked = value;
                    });
                  }
                },
              ),
              MaterialButton(
                onPressed: _checked ? () {} : null,
                child: const Text('Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### Global CheckBox Style in app_theme.dart

You can define a global style for all checkboxes using `checkboxTheme` inside `ThemeData`.

```dart
ThemeData getThemeData(BuildContext context) {
  return ThemeData(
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
  );
}
```

### Local Override in check_box_page.dart

Even with a global `checkboxTheme`, you can override style on a specific `Checkbox` by providing properties directly in that widget.

```dart
Checkbox(
  value: _checked,
  fillColor: WidgetStateProperty.all(
    Colors.blue,
  ),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadiusGeometry.circular(5),
  ),
  onChanged: (value) {
    if (value != null) {
      setState(() {
        _checked = value;
      });
    }
  },
)
```

### CheckboxListTile Example

`CheckboxListTile` combines a checkbox with a list tile, making it ideal for displaying checkbox options with descriptive text. In `check_box_page.dart`, it's used to show a long text description alongside the checkbox.

Key properties:
- `value` — The current checkbox state.
- `controlAffinity` — Position of the checkbox (`leading`, `trailing`, or `platform`).
- `visualDensity` — Controls spacing; `VisualDensity.compact` removes extra padding.
- `contentPadding` — Custom padding for the tile content.
- `title` — The label or description text.
- `onChanged` — Callback when the checkbox state changes.

```dart
CheckboxListTile(
  value: _checked,
  contentPadding: EdgeInsets.zero,
  controlAffinity: ListTileControlAffinity.leading,
  visualDensity: VisualDensity.compact,
  title: const Text(
    'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
  ),
  onChanged: (value) {
    if (value != null) {
      setState(() {
        _checked = value;
      });
    }
  },
)
```

## Radio Example

In `radio_page.dart`, `RadioListTile` widgets are used to present mutually exclusive options where only one selection can be active at a time. The `RadioGroup` widget groups multiple radio tiles together and manages a shared `groupValue` to track the current selection.

State management uses `String?` properties (for example, `_better` and `_gender`) to store the selected value. When a radio option is selected, the `onChanged` callback updates the state with `setState()`.

```dart
class _RadioPageState extends State<RadioPage> {
  String? _better;
  String? _gender;

  void _onBetterChanged(String? value) {
    setState(() {
      _better = value;
    });
  }

  void _onGenderChanged(String? value) {
    setState(() {
      _gender = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(15),
          children: [
            const Text('Witch is better?'),
            RadioGroup(
              groupValue: _better,
              onChanged: _onBetterChanged,
              child: const Column(
                children: [
                  RadioListTile<String>(
                    value: 'flutter',
                    contentPadding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    dense: true,
                    title: Text('flutter'),
                    activeColor: Colors.black,
                  ),
                  RadioListTile<String>(
                    value: 'react native',
                    contentPadding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    dense: true,
                    title: Text('react native'),
                  ),
                ],
              ),
            ),
            const Divider(),
            const Text('What is your gender?'),
            RadioGroup(
              groupValue: _gender,
              onChanged: _onGenderChanged,
              child: const Column(
                children: [
                  RadioListTile<String>(
                    value: 'male',
                    contentPadding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    dense: true,
                    title: Text('male'),
                  ),
                  RadioListTile<String>(
                    value: 'female',
                    contentPadding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    dense: true,
                    title: Text('female'),
                  ),
                  RadioListTile<String>(
                    value: 'other',
                    contentPadding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    dense: true,
                    title: Text('other'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### RadioListTile Example

`RadioListTile` combines a radio button with label content in a single widget, so it is cleaner than building a `Row` manually with `Radio` + `Text`.

Key properties used in this example:
- `value` — The value represented by this radio option.
- `contentPadding` — Controls inner spacing of the tile.
- `visualDensity` — Makes the tile more compact (`VisualDensity.compact`).
- `dense` — Uses tighter vertical layout.
- `title` — Label shown next to the radio control.
- `activeColor` — Per-widget active color override (used in the `flutter` option).

### Global Radio Style in app_theme.dart

You can define a global style for all radio widgets using `radioTheme` inside `ThemeData`.

```dart
ThemeData getThemeData(BuildContext context) {
  return ThemeData(
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.all(
        Colors.pinkAccent,
      ),
    ),
  );
}
```

### Local Override in radio_page.dart

Even with a global `radioTheme`, you can override style in a specific option. In this page, the `flutter` option overrides the active color locally:

```dart
RadioListTile<String>(
  value: 'flutter',
  contentPadding: EdgeInsets.zero,
  visualDensity: VisualDensity.compact,
  dense: true,
  title: Text('flutter'),
  activeColor: Colors.black,
)
```

### Key Radio Properties

- `value` — The value this radio button represents (must match the type of `groupValue`).
- `groupValue` — The currently selected value in the radio group (passed from parent).
- `onChanged` — Callback triggered when a radio option is selected.

The `RadioGroup` widget wraps all options and manages the shared `groupValue`, ensuring only one option is selected at a time.

## Switch Example

In `check_box_page.dart`, a `SwitchListTile` is used to enable or disable a boolean value with a label. It is bound to the same `_checked` state used in the page, so toggling the switch updates the UI immediately.

```dart
SwitchListTile(
  value: _checked,
  inactiveThumbColor: Colors.blueGrey.shade100,
  title: const Text('push notifications'),
  onChanged: (value) {
    setState(() {
      _checked = value;
    });
  },
)
```

### SwitchListTile Properties Used

- `value` — Current switch state.
- `title` — Label displayed next to the switch.
- `onChanged` — Callback that updates state when toggled.
- `inactiveThumbColor` — Local override for the thumb color when the switch is off.

### Global Switch Style in app_theme.dart

You can define a global style for switches using `switchTheme` inside `ThemeData`.

```dart
ThemeData getThemeData(BuildContext context) {
  return ThemeData(
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(
        Colors.amber,
      ),
      trackColor: WidgetStateProperty.all(
        Colors.amber.shade900,
      ),
    ),
  );
}
```

### Local Override in check_box_page.dart

Even with a global `switchTheme`, you can override style in a specific switch. In this page, the switch overrides the off-state thumb color locally:

```dart
SwitchListTile(
  value: _checked,
  inactiveThumbColor: Colors.blueGrey.shade100,
  title: const Text('push notifications'),
  onChanged: (value) {
    setState(() {
      _checked = value;
    });
  },
)
```

## Slider Example

In `slider_page.dart`, a `Slider` is used to select a numeric value in a range. The selected value is stored in a `double` state variable (`_value`) and updated with `setState()` inside `onChanged`.

This version wraps the slider with `RotatedBox(quarterTurns: 3)` to display it vertically instead of horizontally.

```dart
class _SliderPageState extends State<SliderPage> {
  double _value = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              Row(
                children: [
                  const SizedBox(width: 30),
                  SizedBox(
                    height: 200,
                    child: RotatedBox(
                      quarterTurns: 3,
                      child: Slider(
                        value: _value,
                        label: _value.toString(),
                        min: 10,
                        max: 100,
                        divisions: 90,
                        onChanged: (value) {
                          setState(() {
                            _value = value.floorToDouble();
                          });
                        },
                      ),
                    ),
                  ),
                  const Text('lala'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### Global Slider Style in app_theme.dart

You can define a global style for all sliders using `sliderTheme` inside `ThemeData`.

```dart
ThemeData getThemeData(BuildContext context) {
  return ThemeData(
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
```

### Local Override in slider_page.dart

Even with a global `sliderTheme`, you can override style for a specific slider. In this page, one slider overrides theme values using a local `SliderTheme` wrapper and `thumbColor` directly in the widget.

```dart
SliderTheme(
  data: const SliderThemeData(
    trackHeight: 4,
  ),
  child: Slider(
    value: _value2,
    thumbColor: Colors.amber,
    min: 0,
    max: 10,
    divisions: 10,
    onChanged: (value) {
      setState(() {
        _value2 = value.floorToDouble();
      });
    },
  ),
)
```

### Key Slider Properties

- `value` — Current slider position.
- `min` and `max` — Lower and upper limits of the range.
- `divisions` — Number of discrete intervals between `min` and `max`.
- `label` — Text shown while dragging the slider thumb.
- `onChanged` — Callback triggered when the value changes.
- `RotatedBox` with `quarterTurns: 3` — Rotates the slider to a vertical orientation.

## CalendarDatePicker Example

In `calendar_page.dart`, `CalendarDatePicker` is used to select a date within a defined range. The page initializes with a default date and updates the selected value every time the user picks a new day.

This example also uses `selectableDayPredicate` to disable weekends, and adjusts the initial date in `initState` until it matches a valid selectable day.

```dart
class _CalendarPageState extends State<CalendarPage> {
  late DateTime _initialDate, _date;

  @override
  void initState() {
    super.initState();
    _initialDate = DateTime(1993, 2, 13);
    _date = _initialDate;

    while (!_selectableDayPredicate(_initialDate)) {
      _initialDate = _initialDate.add(const Duration(days: 1));
      _date = _initialDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: _save,
            icon: const Icon(Icons.save),
          ),
        ],
      ),
      body: SafeArea(
        child: CalendarDatePicker(
          initialDate: _date,
          firstDate: DateTime(1900, 5),
          lastDate: DateTime.now(),
          onDateChanged: (date) {
            _date = date;
          },
          selectableDayPredicate: _selectableDayPredicate,
        ),
      ),
    );
  }

  bool _selectableDayPredicate(DateTime date) {
    return date.weekday != 6 && date.weekday != 7;
  }

  void _save() {
    if (_initialDate != _date) {
      print(_date);
    }
    Navigator.pop(context);
  }
}
```

### Key CalendarDatePicker Properties

- `initialDate` — Initially highlighted date when the picker is shown.
- `firstDate` and `lastDate` — Allowed date range for selection.
- `onDateChanged` — Callback triggered when the selected date changes.
- `selectableDayPredicate` — Function to enable or disable specific days.

### showDatePicker Example

In `calendar_page.dart`, `showDatePicker` is used from the AppBar action to open a Material date picker dialog. If the user selects a date, the page updates `_date` with `setState()`.

```dart
void _selectDate() async {
  final date = await showDatePicker(
    context: context,
    initialDate: _date,
    builder: (_, child) => WillPopScope(
      child: child!,
      onWillPop: () async => false,
    ),
    firstDate: DateTime(1900, 5),
    lastDate: DateTime.now(),
    initialEntryMode: DatePickerEntryMode.input,
  );

  if (date != null) {
    setState(() {
      _date = date;
    });
  }
}
```

Key properties used in this example:
- `initialDate` — Initial date shown when dialog opens.
- `firstDate` and `lastDate` — Allowed date range.
- `initialEntryMode` — Starts in text input mode.
- `builder` — Wraps the dialog to customize behavior.

### showTimePicker Example

The same page also uses `showTimePicker` to open a time picker dialog. In this example, labels and action button texts are customized.

```dart
void _selectTime() async {
  final timeOfDay = await showTimePicker(
    context: context,
    builder: (_, child) {
      return WillPopScope(
        child: child!,
        onWillPop: () async => false,
      );
    },
    initialTime: const TimeOfDay(hour: 0, minute: 0),
    hourLabelText: 'hora',
    minuteLabelText: 'minutos',
    cancelText: 'Cancelar',
    confirmText: 'Aceptar',
    initialEntryMode: TimePickerEntryMode.input,
  );

  if (timeOfDay != null) {
    print(timeOfDay);
  }
}
```

Key properties used in this example:
- `initialTime` — Initial selected time.
- `hourLabelText` and `minuteLabelText` — Custom field labels.
- `cancelText` and `confirmText` — Custom button text.
- `initialEntryMode` — Starts in text input mode.

## CupertinoDatePicker Example

In `cupertino_calendar_page.dart`, `CupertinoDatePicker` is used to select a date with an iOS-style picker. Unlike the Material `CalendarDatePicker`, it uses a scrollable wheel interface.

The page initializes with a default date and updates the selected value every time the user scrolls the picker wheels via `onDateTimeChanged`.

```dart
class _CupertinoCalendarPageState extends State<CupertinoCalendarPage> {
  late DateTime _date;

  @override
  void initState() {
    super.initState();
    _date = DateTime(2021);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.save),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 200,
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                minimumDate: DateTime(1900),
                initialDateTime: _date,
                maximumDate: DateTime.now(),
                onDateTimeChanged: (date) {
                  setState(() {
                    _date = date;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### Key CupertinoDatePicker Properties

- `mode` — Picker mode: `CupertinoDatePickerMode.date`, `.time`, or `.dateAndTime`.
- `initialDateTime` — Initially selected date/time when the picker is shown.
- `minimumDate` and `maximumDate` — Allowed date range for selection.
- `onDateTimeChanged` — Callback triggered when the picker value changes.

## Resources

- [Flutter desde Cero: Guía Completa Arquitectura Limpia](https://www.udemy.com/course/flutter-desde-cero-darwin-morocho/) - A comprehensive Flutter course by Darwin Morocho that covers clean architecture principles and modern Flutter development practices. This project is developed as part of this learning course.
- [Material Widgets Catalog](https://docs.flutter.dev/ui/widgets/material) - Official Flutter documentation for Material Design widgets, components, and usage examples.
- [Material Colors](https://materialui.co/colors/) - Color palette reference you can use to choose Material color options for the `primarySwatch` field.
- [DartPad](https://dartpad.dev/) - Online editor to quickly write, run, and share Dart and Flutter code snippets in the browser.
- [RegExr: Learn, Build, & Test RegEx](https://regexr.com/) - Interactive tool to learn regex syntax and test pattern matches with explanations.
- [regex101: build, test, and debug regex](https://regex101.com/) - Advanced regex tester with detailed match breakdowns, flavor selection, and debugging tools.
