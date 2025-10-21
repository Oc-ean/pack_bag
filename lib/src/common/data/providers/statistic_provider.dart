import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:pack_bag/src/common/common.dart';

final settingsBoxProvider = Provider<Box<dynamic>>((ref) {
  return Hive.box('settings');
});
final tripStatsProvider = Provider.family<TripStats, String>((ref, tripId) {
  final tripsAsync = ref.watch(tripsStreamProvider);
  return tripsAsync.when(
    data: (trips) {
      try {
        final trip = trips.firstWhere((t) => t.id == tripId);
        return TripStats(
          totalItems: trip.totalItems,
          packedItems: trip.packedItems,
          progress: trip.progress,
          itemsByCategory: _groupItemsByCategory(trip.items),
        );
      } catch (e) {
        return TripStats.empty();
      }
    },
    loading: () => TripStats.empty(),
    error: (_, __) => TripStats.empty(),
  );
});

Map<ItemCategory, List<PackingItem>> _groupItemsByCategory(
  List<PackingItem> items,
) {
  final Map<ItemCategory, List<PackingItem>> grouped = {};
  for (final item in items) {
    grouped.putIfAbsent(item.category, () => []).add(item);
  }
  return grouped;
}
