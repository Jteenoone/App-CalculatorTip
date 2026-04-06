import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipcalculator/models/tip_history.dart';
import 'package:tipcalculator/providers/setting_provider.dart';
import 'history_screen.dart';
import 'setting_screen.dart';
import 'package:tipcalculator/providers/tip_history_provider.dart';

class CalculatorScreen extends ConsumerStatefulWidget {
  const CalculatorScreen({super.key});

  @override
  ConsumerState<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends ConsumerState<CalculatorScreen> {
  double _billAmount = 0;

  final TextEditingController _tipAmountController = TextEditingController();
  final TextEditingController _tipPercentController = TextEditingController();
  final TextEditingController _totalAmountController = TextEditingController();
  final TextEditingController _billAmountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final currentTip = ref.read(settingProvider).defaultTip;
    _tipPercentController.text = currentTip.toString();
  }
  @override
  void dispose() {
    _billAmountController.dispose();
    _tipAmountController.dispose();
    _tipPercentController.dispose();
    _totalAmountController.dispose();
    super.dispose();
  }


  void _calculatorFormPercent() {
    setState(() {
      double tipPercent = (double.tryParse(_tipPercentController.text) ?? 0);
      double tip = _billAmount * tipPercent/100;
      _tipAmountController.text = tip.toStringAsFixed(2);
      _totalAmountController.text = (_billAmount + tip).toStringAsFixed(2);
    });
  }

  void _calculatorFormTipAmount() {
    setState(() {
      if(_billAmount > 0) {
        double tipAmount = double.tryParse(_tipAmountController.text) ?? 0;
        _tipPercentController.text = (tipAmount / _billAmount * 100).toStringAsFixed(2);
        _totalAmountController.text = (_billAmount + tipAmount).toStringAsFixed(2);
      }
    });
  }
  void _calculatorFormAmount() {
    setState(() {
      if(_billAmount > 0) {
        double totalAmount = double.tryParse(_totalAmountController.text) ?? 0;
        double tipAmount = totalAmount - _billAmount;
        _tipAmountController.text = tipAmount.toStringAsFixed(2);
        double tipPercent = (tipAmount / _billAmount * 100);
        _tipPercentController.text = tipPercent.toStringAsFixed(2);
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tip Calculator'),
      actions: [
        IconButton(
          icon: Icon(Icons.history),
          onPressed: () {
            Navigator.push(
            context, MaterialPageRoute(builder: (_) => HistoryScreen()));},
        ),
        IconButton(
          icon: Icon(Icons.settings),
          onPressed: () async {
            final defaultTip = await Navigator.push(
              context, MaterialPageRoute(builder: (_) => SettingScreen())
            );
            if(defaultTip != null) {
              ref.read(settingProvider.notifier).setDefaultTip(defaultTip);
              _tipPercentController.text = defaultTip.toString();
              _calculatorFormPercent();
            }
          },
        )
      ],),
      body: Center (
        child: Column(
          children: [
            _buildCard(label: 'Bill Amount', prefix: '\$',controller: _billAmountController, onChanged: (value) {
              _billAmount = double.tryParse(value) ?? 0;
              _calculatorFormPercent();
            }),
            SizedBox(height: 12),
            _buildCard(label: 'Tip %', suffix: '%', controller: _tipPercentController,onChanged: (value) {

              _calculatorFormPercent();
            }),
            SizedBox(height: 12),
            _buildCard(label: 'Tip Amount', prefix: '\$',controller: _tipAmountController, onChanged: (value) {
              _calculatorFormTipAmount();

            }),
            SizedBox(height: 12,),
            _buildCard(label: 'Total Amount',prefix: '\$', controller: _totalAmountController, onChanged: (value) {

              _calculatorFormAmount();

            }),
            SizedBox(height: 12,),
            ElevatedButton(
                onPressed: () {
                  if(_billAmount != 0) {
                    double tipPercent = double.tryParse(_tipPercentController.text) ?? 0;
                    double tipAmount = double.tryParse(_tipAmountController.text) ?? 0;
                    double totalAmount = double.tryParse(_totalAmountController.text) ?? 0;
                    ref.read(tipHistoryProvider.notifier).addHistory(TipHistory(billAmount: _billAmount, tipPercent: tipPercent, tipAmount: tipAmount, totalAmount: totalAmount, date: DateTime.now()));
                  }
                },
                child: Text('save')
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCard({required String label, String? prefix, String? suffix, TextEditingController? controller, required Function(String) onChanged}) {
    return Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
            padding: EdgeInsets.all(16),
            child: _buildTextField(label: label,prefix: prefix, suffix: suffix, onChanged: onChanged, controller: controller)
        )
    );
  }

  Widget _buildTextField({required String label, String? prefix, String? suffix, TextEditingController? controller, required Function(String) onChanged}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
          labelText: label,
          prefixText: prefix,
          suffixText: suffix,
          filled: true,
          fillColor: Colors.grey[50],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.green, width: 2)
          )
      ), keyboardType: TextInputType.number,
      onChanged: onChanged,
    );
  }
}
