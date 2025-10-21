import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:pack_bag/src/app.dart';
import 'package:pack_bag/src/common/common.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final Directory document = await getApplicationDocumentsDirectory();
  Hive.init(document.path);
  Hive.registerAdapter(PackingItemAdapter());
  Hive.registerAdapter(TripTypeAdapter());
  Hive.registerAdapter(ItemCategoryAdapter());
  Hive.registerAdapter(TripAdapter());

  await Hive.openBox<Trip>('trips');
  await Hive.openBox<PackingItem>('packing_items');
  await Hive.openBox<dynamic>('settings');
  runApp(const ProviderScope(child: App()));
}
