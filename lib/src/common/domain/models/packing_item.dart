import 'package:hive/hive.dart';
import 'package:pack_bag/src/common/common.dart';

part 'packing_item.g.dart';

@HiveType(typeId: 0)
class PackingItem {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final ItemCategory category;

  @HiveField(3)
  final bool isPacked;

  @HiveField(4)
  final int quantity;

  @HiveField(5)
  final String? notes;

  PackingItem({
    required this.id,
    required this.name,
    required this.category,
    this.isPacked = false,
    this.quantity = 1,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category.name,
      'isPacked': isPacked,
      'quantity': quantity,
      'notes': notes,
    };
  }

  factory PackingItem.fromJson(Map<String, dynamic> json) {
    return PackingItem(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      category: ItemCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => ItemCategory.custom,
      ),
      isPacked: json['isPacked'] as bool? ?? false,
      quantity: json['quantity'] as int? ?? 1,
      notes: json['notes'] as String? ?? '',
    );
  }

  PackingItem copyWith({
    String? id,
    String? name,
    ItemCategory? category,
    bool? isPacked,
    int? quantity,
    String? notes,
  }) {
    return PackingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      isPacked: isPacked ?? this.isPacked,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
    );
  }
}
