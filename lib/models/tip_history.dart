
import 'package:hive/hive.dart';
part 'tip_history.g.dart';

@HiveType(typeId: 0)
class TipHistory extends HiveObject {
  @HiveField(0)
  final double billAmount;

  @HiveField(1)
  final double tipPercent;

  @HiveField(2)
  final double tipAmount;

  @HiveField(3)
  final double totalAmount;

  @HiveField(4)
  final DateTime date;

  TipHistory({
    required this.billAmount,
    required this.tipPercent,
    required this.tipAmount,
    required this.totalAmount,
    required this.date
  });
}