import 'package:flutter/material.dart';

class SettingScreen extends StatefulWidget {
  final double currentTip;
  const SettingScreen({super.key, required this.currentTip});
  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  late TextEditingController _defaultTipController;
  @override
  void initState() {
    super.initState();
    _defaultTipController = TextEditingController(text: widget.currentTip.toString());
  }

  @override
  void dispose() {
    _defaultTipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Setting')),
      body:  Padding(
          padding: EdgeInsets.all(16),
          child: Column(
              children: [
                Card(
                child: Padding(
                padding: EdgeInsets.all(16),
                 child: TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Default TipPercent%',
                      suffixText: '%',
                      border: UnderlineInputBorder()
                    ),
                    controller: _defaultTipController,
                    keyboardType: TextInputType.number
                  ),
                ),
              ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: ()  {
                    double defaultTip = double.tryParse(_defaultTipController.text) ?? 0;
                    Navigator.pop(context, defaultTip);
                  },
                  child: Text('save'),
                )
              ]
          )
      )
    );
  }
}

