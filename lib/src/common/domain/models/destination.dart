import 'package:flutter/material.dart';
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
