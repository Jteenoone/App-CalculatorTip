import 'package:flutter/material.dart';
import 'package:tipcalculator/models/tip_history.dart';

class HistoryScreen extends StatefulWidget {
  final List<TipHistory> history;
  const HistoryScreen({super.key, required this.history});

  @override
  State<HistoryScreen> createState () => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: widget.history.isEmpty
        ? Center(
        child: Text('Chưa có lịch sử ', style: TextStyle(color: Colors.grey),),
      ) : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: widget.history.length,
        itemBuilder: (context, index) {
          final item = widget.history[index];
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bill: \$ ${item.billAmount.toStringAsFixed(2)}'),
                Text('Tip: \$ ${item.tipAmount.toStringAsFixed(2)} (${item.tipPercent.toStringAsFixed(2)}%)'),
                Text('Tip; \$ ${item.totalAmount.toStringAsFixed(2)}')
              ],
            ),),
          );
        },
      )
    );
  }
}