import 'package:flutter/material.dart';

class CheckBoxPage extends StatefulWidget {
  const CheckBoxPage({super.key});

  @override
  State<CheckBoxPage> createState() => _CheckBoxPageState();
}

class _CheckBoxPageState extends State<CheckBoxPage> {
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                const Text(
'''
Lorem Ipsum is simply dummy text of the printing and typesetting industry.
Lorem Ipsum has been the industry's standard dummy text ever since 1966,
when designers at Letraset and James Mosley, the librarian at St Bride Printing Library in London,
took a 1914 Cicero translation and scrambled it to make dummy text for Letraset's Body Type sheets.
It has survived not only many decades, but also the leap into electronic typesetting,
remaining essentially unchanged. It was popularised thanks to these sheets and more recently
with desktop publishing software including versions of Lorem Ipsum.
'''
                ),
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
                ),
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
                ),
                const Divider(),
                SwitchListTile(
                  value: _checked,
                  inactiveThumbColor: Colors.blueGrey.shade100,
                  title: const Text('push notifications'),
                  onChanged: (value) {
                    setState(() {
                      _checked = value;
                    });
                  },
                ),
                const Divider(),
                MaterialButton(
                  onPressed: _checked ? () {} : null,
                  child: const Text('Next'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}