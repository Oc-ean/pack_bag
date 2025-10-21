// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_category.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ItemCategoryAdapter extends TypeAdapter<ItemCategory> {
  @override
  final int typeId = 2;

  @override
  ItemCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ItemCategory.clothing;
      case 1:
        return ItemCategory.toiletries;
      case 2:
        return ItemCategory.electronics;
      case 3:
        return ItemCategory.documents;
      case 4:
        return ItemCategory.medicine;
      case 5:
        return ItemCategory.accessories;
      case 6:
        return ItemCategory.outdoor;
      case 7:
        return ItemCategory.entertainment;
      case 8:
        return ItemCategory.custom;
      default:
        return ItemCategory.clothing;
    }
  }

  @override
  void write(BinaryWriter writer, ItemCategory obj) {
    switch (obj) {
      case ItemCategory.clothing:
        writer.writeByte(0);
        break;
      case ItemCategory.toiletries:
        writer.writeByte(1);
        break;
      case ItemCategory.electronics:
        writer.writeByte(2);
        break;
      case ItemCategory.documents:
        writer.writeByte(3);
        break;
      case ItemCategory.medicine:
        writer.writeByte(4);
        break;
      case ItemCategory.accessories:
        writer.writeByte(5);
        break;
      case ItemCategory.outdoor:
        writer.writeByte(6);
        break;
      case ItemCategory.entertainment:
        writer.writeByte(7);
        break;
      case ItemCategory.custom:
        writer.writeByte(8);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItemCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
