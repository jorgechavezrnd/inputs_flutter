import 'package:flutter/material.dart';

class RadioPage extends StatefulWidget {
  const RadioPage({super.key});

  @override
  State<RadioPage> createState() => _RadioPageState();
}

class _RadioPageState extends State<RadioPage> {
  String? _better;
  String? _gender;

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
              onChanged: (value) {
                setState(() {
                  _better = value;
                });
              },
              child: const Column(
                children: [
                  Row(
                    children: [
                      Radio<String>(
                        value: 'flutter',
                      ),
                      Text('flutter'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(
                        value: 'react native',
                      ),
                      Text('react native'),
                    ],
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
              onChanged: (value) {
                setState(() {
                  _gender = value;
                });
              },
              child: const Column(
                children: [
                  Row(
                    children: [
                      Radio<String>(
                        value: 'male',
                      ),
                      Text('male'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(
                        value: 'female',
                      ),
                      Text('female'),
                    ],
                  ),
                  Row(
                    children: [
                      Radio<String>(
                        value: 'other',
                      ),
                      Text('other'),
                    ],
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