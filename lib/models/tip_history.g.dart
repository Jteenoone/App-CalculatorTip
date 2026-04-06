// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tip_history.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TipHistoryAdapter extends TypeAdapter<TipHistory> {
  @override
  final int typeId = 0;

  @override
  TipHistory read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TipHistory(
      billAmount: fields[0] as double,
      tipPercent: fields[1] as double,
      tipAmount: fields[2] as double,
      totalAmount: fields[3] as double,
      date: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, TipHistory obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.billAmount)
      ..writeByte(1)
      ..write(obj.tipPercent)
      ..writeByte(2)
      ..write(obj.tipAmount)
      ..writeByte(3)
      ..write(obj.totalAmount)
      ..writeByte(4)
      ..write(obj.date);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TipHistoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
