import 'package:pack_bag/src/common/common.dart';

class TripStats {
  final int totalItems;
  final int packedItems;
  final double progress;
  final Map<ItemCategory, List<PackingItem>> itemsByCategory;

  TripStats({
    required this.totalItems,
    required this.packedItems,
    required this.progress,
    required this.itemsByCategory,
  });

  factory TripStats.empty() {
    return TripStats(
      totalItems: 0,
      packedItems: 0,
      progress: 0.0,
      itemsByCategory: {},
    );
  }
}
