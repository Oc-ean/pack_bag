import 'package:hive/hive.dart';
import 'package:pack_bag/src/common/common.dart';

part 'trip.g.dart';

@HiveType(typeId: 1)
class Trip {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String destination;

  @HiveField(3)
  final DateTime startDate;

  @HiveField(4)
  final DateTime endDate;

  @HiveField(5)
  final TripType type;

  @HiveField(6)
  final List<PackingItem> items;

  @HiveField(7)
  final String? weatherInfo;

  @HiveField(8)
  final DateTime createdAt;

  Trip({
    required this.id,
    required this.name,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.type,
    required this.items,
    this.weatherInfo,
    required this.createdAt,
  });

  int get totalItems => items.length;

  int get packedItems => items.where((item) => item.isPacked).length;

  double get progress => totalItems > 0 ? packedItems / totalItems : 0.0;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'destination': destination,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'type': type.name,
      'items': items.map((item) => item.toJson()).toList(),
      'weatherInfo': weatherInfo,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      destination: json['destination'] as String? ?? '',
      startDate: DateTime.parse(json['startDate'] as String? ?? ''),
      endDate: DateTime.parse(json['endDate'] as String? ?? ''),
      type: TripType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => TripType.custom,
      ),
      items: (json['items'] as List?)
              ?.map(
                  (item) => PackingItem.fromJson(item as Map<String, dynamic>),)
              .toList() ??
          [],
      weatherInfo: json['weatherInfo'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String? ?? ''),
    );
  }

  Trip copyWith({
    String? id,
    String? name,
    String? destination,
    DateTime? startDate,
    DateTime? endDate,
    TripType? type,
    List<PackingItem>? items,
    String? weatherInfo,
    DateTime? createdAt,
  }) {
    return Trip(
      id: id ?? this.id,
      name: name ?? this.name,
      destination: destination ?? this.destination,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      type: type ?? this.type,
      items: items ?? this.items,
      weatherInfo: weatherInfo ?? this.weatherInfo,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
