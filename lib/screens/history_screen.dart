import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipcalculator/models/tip_history.dart';
import 'package:tipcalculator/providers/tip_history_provider.dart';



class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(tipHistoryProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: history.isEmpty
        ? Center(
        child: Text('Chưa có lịch sử ', style: TextStyle(color: Colors.grey),),
      ) : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: history.length,
        itemBuilder: (context, index) {
          final item = history[index];
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bill: \$ ${item.billAmount.toStringAsFixed(2)}'),
                Text('Tip: \$ ${item.tipAmount.toStringAsFixed(2)} (${item.tipPercent.toStringAsFixed(2)}%)'),
                Text('TotalAmount: \$ ${item.totalAmount.toStringAsFixed(2)}')
              ],
            ),),
          );
        },
      )
    );
  }
}