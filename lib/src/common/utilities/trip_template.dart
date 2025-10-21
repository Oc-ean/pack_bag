import 'package:pack_bag/src/common/common.dart';

List<PackingItem> getTemplateItems(TripType type) {
  final baseItems = [
    PackingItem(
      id: 'doc_1',
      name: 'Passport/ID',
      category: ItemCategory.documents,
    ),
    PackingItem(
      id: 'doc_2',
      name: 'Travel tickets',
      category: ItemCategory.documents,
    ),
    PackingItem(
      id: 'toilet_1',
      name: 'Toothbrush',
      category: ItemCategory.toiletries,
    ),
    PackingItem(
      id: 'toilet_2',
      name: 'Toothpaste',
      category: ItemCategory.toiletries,
    ),
    PackingItem(
      id: 'toilet_3',
      name: 'Shampoo',
      category: ItemCategory.toiletries,
    ),
    PackingItem(
      id: 'elec_1',
      name: 'Phone charger',
      category: ItemCategory.electronics,
    ),
    PackingItem(
      id: 'med_1',
      name: 'First aid kit',
      category: ItemCategory.medicine,
    ),
  ];

  switch (type) {
    case TripType.beach:
      return [
        ...baseItems,
        PackingItem(
          id: 'cloth_1',
          name: 'Swimsuit',
          category: ItemCategory.clothing,
          quantity: 2,
        ),
        PackingItem(
          id: 'cloth_2',
          name: 'Beach towel',
          category: ItemCategory.clothing,
        ),
        PackingItem(
          id: 'acc_1',
          name: 'Sunglasses',
          category: ItemCategory.accessories,
        ),
        PackingItem(
          id: 'toilet_4',
          name: 'Sunscreen',
          category: ItemCategory.toiletries,
        ),
        PackingItem(
          id: 'acc_2',
          name: 'Hat',
          category: ItemCategory.accessories,
        ),
        PackingItem(
          id: 'cloth_3',
          name: 'Flip flops',
          category: ItemCategory.clothing,
        ),
      ];
    case TripType.hiking:
      return [
        ...baseItems,
        PackingItem(
          id: 'out_1',
          name: 'Hiking boots',
          category: ItemCategory.outdoor,
        ),
        PackingItem(
          id: 'out_2',
          name: 'Backpack',
          category: ItemCategory.outdoor,
        ),
        PackingItem(
          id: 'out_3',
          name: 'Water bottle',
          category: ItemCategory.outdoor,
        ),
        PackingItem(
          id: 'cloth_4',
          name: 'Rain jacket',
          category: ItemCategory.clothing,
        ),
        PackingItem(
          id: 'out_4',
          name: 'Trail map',
          category: ItemCategory.outdoor,
        ),
        PackingItem(
          id: 'med_2',
          name: 'Insect repellent',
          category: ItemCategory.medicine,
        ),
      ];
    case TripType.business:
      return [
        ...baseItems,
        PackingItem(
          id: 'cloth_5',
          name: 'Business suit',
          category: ItemCategory.clothing,
          quantity: 2,
        ),
        PackingItem(
          id: 'cloth_6',
          name: 'Dress shoes',
          category: ItemCategory.clothing,
        ),
        PackingItem(
          id: 'elec_2',
          name: 'Laptop',
          category: ItemCategory.electronics,
        ),
        PackingItem(
          id: 'elec_3',
          name: 'Business cards',
          category: ItemCategory.documents,
        ),
        PackingItem(
          id: 'acc_3',
          name: 'Briefcase',
          category: ItemCategory.accessories,
        ),
      ];
    case TripType.camping:
      return [
        ...baseItems,
        PackingItem(
          id: 'out_5',
          name: 'Tent',
          category: ItemCategory.outdoor,
        ),
        PackingItem(
          id: 'out_6',
          name: 'Sleeping bag',
          category: ItemCategory.outdoor,
        ),
        PackingItem(
          id: 'out_7',
          name: 'Camping stove',
          category: ItemCategory.outdoor,
        ),
        PackingItem(
          id: 'out_8',
          name: 'Flashlight',
          category: ItemCategory.outdoor,
        ),
        PackingItem(
          id: 'out_9',
          name: 'Matches/Lighter',
          category: ItemCategory.outdoor,
        ),
      ];
    case TripType.city:
      return [
        ...baseItems,
        PackingItem(
          id: 'cloth_7',
          name: 'Comfortable walking shoes',
          category: ItemCategory.clothing,
        ),
        PackingItem(
          id: 'elec_4',
          name: 'Camera',
          category: ItemCategory.electronics,
        ),
        PackingItem(
          id: 'doc_3',
          name: 'City maps/guides',
          category: ItemCategory.documents,
        ),
        PackingItem(
          id: 'acc_4',
          name: 'Day bag',
          category: ItemCategory.accessories,
        ),
      ];
    default:
      return baseItems;
  }
}
