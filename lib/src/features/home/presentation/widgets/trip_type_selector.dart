import 'package:flutter/material.dart';
import 'package:pack_bag/src/common/common.dart';
import 'package:pack_bag/src/features/features.dart';

class TripTypeSelector extends StatelessWidget {
  final TripType selectedType;
  final void Function(TripType) onTypeSelected;

  const TripTypeSelector({
    required this.selectedType,
    required this.onTypeSelected,
  });

  @override
  Widget build(BuildContext context) {
    final types = [
      TripTypeOption(TripType.beach, Icons.beach_access, 'Beach'),
      TripTypeOption(TripType.hiking, Icons.hiking, 'Hiking'),
      TripTypeOption(TripType.business, Icons.business_center, 'Business'),
      TripTypeOption(TripType.city, Icons.location_city, 'City'),
      TripTypeOption(TripType.camping, Icons.nature_people, 'Camping'),
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: types.map((option) {
        final isSelected = selectedType == option.type;
        return TripTypeChip(
          option: option,
          isSelected: isSelected,
          onTap: () => onTypeSelected(option.type),
        );
      }).toList(),
    );
  }
}
