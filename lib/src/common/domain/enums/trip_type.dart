import 'package:hive/hive.dart';

part 'trip_type.g.dart';

@HiveType(typeId: 3)
enum TripType {
  @HiveField(0)
  beach,

  @HiveField(1)
  hiking,

  @HiveField(2)
  business,

  @HiveField(3)
  city,

  @HiveField(4)
  camping,

  @HiveField(5)
  custom,
}
