import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pack_bag/src/common/common.dart';
import 'package:share_plus/share_plus.dart';

String formatDateRange(DateTime start, DateTime end) {
  final months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  if (start.month == end.month && start.year == end.year) {
    return '${months[start.month - 1]} ${start.day}-${end.day}, ${end.year}';
  } else if (start.year == end.year) {
    return '${months[start.month - 1]} ${start.day} - ${months[end.month - 1]} ${end.day}, ${end.year}';
  } else {
    return '${months[start.month - 1]} ${start.day}, ${start.year} - ${months[end.month - 1]} ${end.day}, ${end.year}';
  }
}

IconData getCategoryIcon(ItemCategory category) {
  switch (category) {
    case ItemCategory.clothing:
      return Icons.checkroom;
    case ItemCategory.toiletries:
      return Icons.spa;
    case ItemCategory.electronics:
      return Icons.devices;
    case ItemCategory.documents:
      return Icons.description;
    case ItemCategory.medicine:
      return Icons.medical_services;
    case ItemCategory.accessories:
      return Icons.watch;
    case ItemCategory.outdoor:
      return Icons.hiking;
    case ItemCategory.entertainment:
      return Icons.sports_esports;
    default:
      return Icons.category;
  }
}

String getCategoryName(ItemCategory category) {
  return category.name[0].toUpperCase() + category.name.substring(1);
}

void showAddItemDialog(BuildContext context, WidgetRef ref, String tripId) {
  showDialog<void>(
    context: context,
    builder: (context) => AddItemDialog(
      onAdd: (item) {
        ref.read(tripRepositoryProvider).addItem(tripId, item);
      },
    ),
  );
}

void shareTrip(Trip trip, TripStats stats) {
  final text = '''
🎒 ${trip.name}
📍 ${trip.destination}
📅 ${trip.startDate.day}/${trip.startDate.month} - ${trip.endDate.day}/${trip.endDate.month}/${trip.endDate.year}

Progress: ${stats.packedItems}/${stats.totalItems} items packed (${(stats.progress * 100).toStringAsFixed(0)}%)

Created with PackBag 🌴
    ''';

  Share.share(text);
}

void deleteTrip(
    {required BuildContext context,
    required VoidCallback onTap,
    required String tripId}) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.localizations.deleteTrip),
      content: Text(context.localizations.deleteTripConfirm),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.localizations.cancel),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onTap.call();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.localizations.tripDeleted),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            );
            context.pop();
          },
          child: Text(
            context.localizations.delete,
            style: const TextStyle(color: Colors.red),
          ),
        ),
      ],
    ),
  );
}
