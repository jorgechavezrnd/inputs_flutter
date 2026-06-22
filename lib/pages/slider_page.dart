import 'package:flutter/material.dart';

class SliderPage extends StatefulWidget {
  const SliderPage({super.key});

  @override
  State<SliderPage> createState() => _SliderPageState();
}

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
        )
      ),
    );
  }
}
