
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:tipcalculator/models/tip_history.dart';

class TipHistoryNotifier extends StateNotifier<List<TipHistory>> {
  final Box<TipHistory> _box;
  TipHistoryNotifier(this._box): super([]){
    _loadData();
  }

  void _loadData() {
    state = _box.values.toList();
  }

  void addHistory(TipHistory history) {
    _box.add(history);
    state = _box.values.toList();
  }

  void updateHistory(TipHistory history, TipHistory newHistory) {
    final key = history.key;
    _box.put(key, newHistory);
    state = _box.values.toList();
  }

  void deleteHistory(TipHistory history) {
    final key = history.key;
    _box.delete(key);
    state = _box.values.toList();
  }
}
final tipHistoryProvider = StateNotifierProvider<TipHistoryNotifier, List<TipHistory>>((ref) {
  final box = Hive.box<TipHistory>('tip_history');
  return TipHistoryNotifier(box);
});