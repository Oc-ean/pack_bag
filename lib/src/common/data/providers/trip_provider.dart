import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:pack_bag/src/common/common.dart';

final tripsBoxProvider = Provider<Box<Trip>>((ref) {
  return Hive.box<Trip>('trips');
});

final tripRepositoryProvider = Provider<TripRepository>((ref) {
  final tripsBox = ref.watch(tripsBoxProvider);
  return TripRepositoryImpl(tripsBox);
});

final tripsStreamProvider = StreamProvider<List<Trip>>((ref) {
  final repository = ref.watch(tripRepositoryProvider);
  return repository.getTripsStream();
});

class SelectedTripIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  Future<void> selectTrip(String id) async {
    state = id;
  }

  void clearSelection() {
    state = null;
  }
}

final selectedTripIdProvider =
    NotifierProvider<SelectedTripIdNotifier, String?>(
  () => SelectedTripIdNotifier(),
);

final selectedTripProvider = Provider<Trip?>((ref) {
  final tripId = ref.watch(selectedTripIdProvider);
  if (tripId == null) return null;

  final tripsAsync = ref.watch(tripsStreamProvider);
  return tripsAsync.when(
    data: (trips) {
      try {
        return trips.firstWhere((trip) => trip.id == tripId);
      } catch (e) {
        return trips.isNotEmpty ? trips.first : null;
      }
    },
    loading: () => null,
    error: (_, __) => null,
  );
});
