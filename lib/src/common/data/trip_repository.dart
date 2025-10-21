import 'package:hive/hive.dart';
import 'package:pack_bag/src/common/common.dart';

abstract class TripRepository {
  Stream<List<Trip>> getTripsStream();
  Future<Trip?> getTripById(String tripId);
  Future<void> createTrip(Trip trip);
  Future<void> updateTrip(Trip trip);
  Future<void> deleteTrip(String tripId);
  Future<void> toggleItemPacked(String tripId, String itemId);
  Future<void> addItem(String tripId, PackingItem item);
  Future<void> removeItem(String tripId, String itemId);
  Future<void> updateItem(String tripId, PackingItem item);
  List<Trip> getAllTrips();
}

class TripRepositoryImpl implements TripRepository {
  final Box<Trip> _tripsBox;

  TripRepositoryImpl(this._tripsBox);

  @override
  Stream<List<Trip>> getTripsStream() {
    return Stream<List<Trip>>.periodic(const Duration(milliseconds: 300), (_) {
      return getAllTrips();
    }).distinct(_listsEqual);
  }

  bool _listsEqual(List<Trip> a, List<Trip> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i].id != b[i].id ||
          a[i].items.length != b[i].items.length ||
          a[i].packedItems != b[i].packedItems) {
        return false;
      }
    }
    return true;
  }

  @override
  List<Trip> getAllTrips() {
    final trips = _tripsBox.values.toList();
    trips.sort((a, b) => b.startDate.compareTo(a.startDate));
    return trips;
  }

  @override
  Future<Trip?> getTripById(String tripId) async {
    try {
      return _tripsBox.get(tripId);
    } catch (e) {
      throw Exception('Failed to get trip: $e');
    }
  }

  @override
  Future<void> createTrip(Trip trip) async {
    try {
      await _tripsBox.put(trip.id, trip);
    } catch (e) {
      throw Exception('Failed to create trip: $e');
    }
  }

  @override
  Future<void> updateTrip(Trip trip) async {
    try {
      await _tripsBox.put(trip.id, trip);
    } catch (e) {
      throw Exception('Failed to update trip: $e');
    }
  }

  @override
  Future<void> deleteTrip(String tripId) async {
    try {
      await _tripsBox.delete(tripId);
    } catch (e) {
      throw Exception('Failed to delete trip: $e');
    }
  }

  @override
  Future<void> toggleItemPacked(String tripId, String itemId) async {
    try {
      final trip = await getTripById(tripId);
      if (trip == null) throw Exception('Trip not found');

      final updatedItems = trip.items.map((item) {
        if (item.id == itemId) {
          return item.copyWith(isPacked: !item.isPacked);
        }
        return item;
      }).toList();

      await updateTrip(trip.copyWith(items: updatedItems));
    } catch (e) {
      throw Exception('Failed to toggle item: $e');
    }
  }

  @override
  Future<void> addItem(String tripId, PackingItem item) async {
    try {
      final trip = await getTripById(tripId);
      if (trip == null) throw Exception('Trip not found');

      final updatedItems = [...trip.items, item];
      await updateTrip(trip.copyWith(items: updatedItems));
    } catch (e) {
      throw Exception('Failed to add item: $e');
    }
  }

  @override
  Future<void> removeItem(String tripId, String itemId) async {
    try {
      final trip = await getTripById(tripId);
      if (trip == null) throw Exception('Trip not found');

      final updatedItems =
          trip.items.where((item) => item.id != itemId).toList();
      await updateTrip(trip.copyWith(items: updatedItems));
    } catch (e) {
      throw Exception('Failed to remove item: $e');
    }
  }

  @override
  Future<void> updateItem(String tripId, PackingItem item) async {
    try {
      final trip = await getTripById(tripId);
      if (trip == null) throw Exception('Trip not found');

      final updatedItems = trip.items.map((i) {
        if (i.id == item.id) return item;
        return i;
      }).toList();

      await updateTrip(trip.copyWith(items: updatedItems));
    } catch (e) {
      throw Exception('Failed to update item: $e');
    }
  }
}
