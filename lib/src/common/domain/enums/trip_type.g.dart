// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_type.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TripTypeAdapter extends TypeAdapter<TripType> {
  @override
  final int typeId = 3;

  @override
  TripType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TripType.beach;
      case 1:
        return TripType.hiking;
      case 2:
        return TripType.business;
      case 3:
        return TripType.city;
      case 4:
        return TripType.camping;
      case 5:
        return TripType.custom;
      default:
        return TripType.beach;
    }
  }

  @override
  void write(BinaryWriter writer, TripType obj) {
    switch (obj) {
      case TripType.beach:
        writer.writeByte(0);
        break;
      case TripType.hiking:
        writer.writeByte(1);
        break;
      case TripType.business:
        writer.writeByte(2);
        break;
      case TripType.city:
        writer.writeByte(3);
        break;
      case TripType.camping:
        writer.writeByte(4);
        break;
      case TripType.custom:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TripTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
