import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../database/hive_service.dart';
import '../models/price_entry.dart';

class PriceProvider with ChangeNotifier {
  late Box<PriceEntry> _priceEntriesBox;
  late Box<PriceEntry> _deletedEntriesBox;

  Future<void> initialize() async {
    _priceEntriesBox = HiveService.priceEntryBox;
    _deletedEntriesBox = await Hive.openBox<PriceEntry>('deleted_price_entries');
    notifyListeners();
  }

  List<PriceEntry> get priceEntries {
    try {
      return _priceEntriesBox.isOpen ? _priceEntriesBox.values.toList() : [];
    } catch (e) {
      print('Error accessing price entries: $e');
      return [];
    }
  }

  List<PriceEntry> get deletedPrices {
    try {
      return _deletedEntriesBox.isOpen ? _deletedEntriesBox.values.toList() : [];
    } catch (e) {
      print('Error accessing deleted price entries: $e');
      return [];
    }
  }

  Future<void> addPriceEntry(PriceEntry entry) async {
    try {
      await _priceEntriesBox.add(entry);
      notifyListeners();
    } catch (e) {
      print('Error adding price entry: $e');
    }
  }

  Future<void> removePriceEntry(PriceEntry entry) async {
    try {
      // ✅ Create a copy of the entry before moving it to another box
  PriceEntry deletedEntry = PriceEntry(
  productName: entry.productName,
  category: entry.category, // ✅ Include category field
  storeName: entry.storeName,
  price: entry.price,
  date: entry.date,
  notes: entry.notes, // ✅ Ensure notes are included
);


      await _deletedEntriesBox.add(deletedEntry); // Move entry to deleted list
      await _priceEntriesBox.delete(entry.key); // Remove from active list

      notifyListeners();
    } catch (e) {
      print('Error removing price entry: $e');
    }
  }

  Future<void> restorePriceEntry(PriceEntry entry) async {
  try {
    // ✅ Create a copy before restoring
  PriceEntry restoredEntry = PriceEntry(
  productName: entry.productName,
  category: entry.category, // ✅ Include category field
  storeName: entry.storeName,
  price: entry.price,
  date: entry.date,
  notes: entry.notes,
);

    await _priceEntriesBox.add(restoredEntry); // Move back to active list
    await _deletedEntriesBox.delete(entry.key); // Remove from deleted list

    notifyListeners();
  } catch (e) {
    print('Error restoring price entry: $e');
  }
}
}
