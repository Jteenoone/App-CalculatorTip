

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tipcalculator/models/tip_history.dart';
import 'package:tipcalculator/providers/setting_provider.dart';
import 'screens/calculator_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(TipHistoryAdapter());
  await Hive.openBox<TipHistory>('tip_history');
  final prefs = await SharedPreferences.getInstance();
  runApp(ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs)
      ],
      child:MyApp()
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      useMaterial3: true
      ),
      home: const CalculatorScreen(),
    );
  }
}

