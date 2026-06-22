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
              Slider(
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
            ],
          ),
        )
      ),
    );
  }
}
