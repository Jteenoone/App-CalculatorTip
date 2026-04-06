import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipcalculator/providers/setting_provider.dart';

class SettingScreen extends ConsumerStatefulWidget {
  const SettingScreen({super.key});
  @override
  ConsumerState<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends ConsumerState<SettingScreen> {
  late TextEditingController _defaultTipController;
  @override
  void initState() {
    super.initState();
    final currentTip = ref.read(settingProvider).defaultTip;
    _defaultTipController = TextEditingController(text: currentTip.toString());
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

