import 'dart:ui';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pack_bag/src/common/common.dart';

class Destination {
  final String name;
  final String country;
  final String emoji;
  final Color color;
  final TripType suggestedType;
  final List<String> highlights;

  Destination({
    required this.name,
    required this.country,
    required this.emoji,
    required this.color,
    required this.suggestedType,
    required this.highlights,
  });
}

final destinationsProvider = Provider<List<Destination>>((ref) {
  return [
    Destination(
      name: 'Bali',
      country: 'Indonesia',
      emoji: '🏝️',
      color: const Color(0xFF06B6D4),
      suggestedType: TripType.beach,
      highlights: ['Beaches', 'Temples', 'Rice Terraces'],
    ),
    Destination(
      name: 'Paris',
      country: 'France',
      emoji: '🗼',
      color: const Color(0xFF8B5CF6),
      suggestedType: TripType.city,
      highlights: ['Eiffel Tower', 'Museums', 'Cafes'],
    ),
    Destination(
      name: 'Tokyo',
      country: 'Japan',
      emoji: '🗾',
      color: const Color(0xFFEC4899),
      suggestedType: TripType.city,
      highlights: ['Temples', 'Food', 'Technology'],
    ),
    Destination(
      name: 'Swiss Alps',
      country: 'Switzerland',
      emoji: '⛰️',
      color: const Color(0xFF059669),
      suggestedType: TripType.hiking,
      highlights: ['Mountains', 'Hiking', 'Nature'],
    ),
    Destination(
      name: 'New York',
      country: 'USA',
      emoji: '🗽',
      color: const Color(0xFF0891B2),
      suggestedType: TripType.city,
      highlights: ['Skyline', 'Broadway', 'Museums'],
    ),
    Destination(
      name: 'Maldives',
      country: 'Maldives',
      emoji: '🏖️',
      color: const Color(0xFF14B8A6),
      suggestedType: TripType.beach,
      highlights: ['Beaches', 'Diving', 'Resorts'],
    ),
  ];
});

class SelectedDestinationNotifier extends Notifier<Destination?> {
  @override
  Destination? build() => null;

  Future<void> select(Destination? destination) async {
    state = destination;
  }

  void clear() => state = null;
}

final selectedDestinationProvider =
    NotifierProvider<SelectedDestinationNotifier, Destination?>(
  SelectedDestinationNotifier.new,
);

class SelectedTripTypeNotifier extends Notifier<TripType?> {
  @override
  TripType? build() => null;

  Future<void> selectTripType(TripType? type) async {
    state = type;
  }

  void clear() => state = null;
}

final selectedTripTypeProvider =
    NotifierProvider<SelectedTripTypeNotifier, TripType?>(
  SelectedTripTypeNotifier.new,
);
