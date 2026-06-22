import 'package:flutter/material.dart';

class RadioPage extends StatefulWidget {
  const RadioPage({super.key});

  @override
  State<RadioPage> createState() => _RadioPageState();
}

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
            const Text(
              'Witch is better?',
            ),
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
            const Text(
              'What is your gender?',
            ),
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