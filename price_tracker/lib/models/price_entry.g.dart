// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_entry.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PriceEntryAdapter extends TypeAdapter<PriceEntry> {
  @override
  final int typeId = 1;

  @override
  PriceEntry read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PriceEntry(
      productName: fields[0] as String,
      price: fields[1] as double,
      date: fields[2] as DateTime,
      storeName: fields[3] as String,
      notes: fields[4] as String,
      category: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, PriceEntry obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.productName)
      ..writeByte(1)
      ..write(obj.price)
      ..writeByte(2)
      ..write(obj.date)
      ..writeByte(3)
      ..write(obj.storeName)
      ..writeByte(4)
      ..write(obj.notes)
      ..writeByte(5)
      ..write(obj.category);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PriceEntryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
