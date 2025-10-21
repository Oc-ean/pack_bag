import 'package:hive/hive.dart';

part 'item_category.g.dart';

@HiveType(typeId: 2)
enum ItemCategory {
  @HiveField(0)
  clothing,

  @HiveField(1)
  toiletries,

  @HiveField(2)
  electronics,

  @HiveField(3)
  documents,

  @HiveField(4)
  medicine,

  @HiveField(5)
  accessories,

  @HiveField(6)
  outdoor,

  @HiveField(7)
  entertainment,

  @HiveField(8)
  custom,
}
