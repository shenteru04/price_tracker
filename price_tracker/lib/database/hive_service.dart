import 'package:hive/hive.dart';
import '../models/product.dart';
import '../models/price_entry.dart';

class HiveService {
  // Initialize Hive and open boxes
  static Future<void> init() async {
    try {
      // Initialize Hive
      print('Initializing Hive...');
      await Hive.initFlutter();
      print('Hive initialized successfully.');

      // Register adapters only if they are not already registered
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(ProductAdapter());
      }
      if (!Hive.isAdapterRegistered(1)) {
        Hive.registerAdapter(PriceEntryAdapter());
      }
      print('Adapters registered successfully.');

      // Open boxes
      print('Opening products box...');
      await Hive.openBox<Product>('products').then((box) {
        print('Products box opened: ${box.isOpen}');
      });

      print('Opening price entries box...');
      await Hive.openBox<PriceEntry>('priceEntries').then((box) {
        print('Price Entries box opened: ${box.isOpen}');
      });

      print('HiveService initialization completed.');
    } catch (e) {
      print('Error initializing Hive: $e');
      rethrow; // Rethrow the error to stop the app if initialization fails
    }
  }

  // Getter for the products box
  static Box<Product> get productBox {
    try {
      final box = Hive.box<Product>('products');
      if (!box.isOpen) {
        throw Exception('Products box is not open.');
      }
      return box;
    } catch (e) {
      print('Error accessing products box: $e');
      rethrow;
    }
  }

  // Getter for the price entries box
  static Box<PriceEntry> get priceEntryBox {
    try {
      final box = Hive.box<PriceEntry>('priceEntries');
      if (!box.isOpen) {
        throw Exception('Price Entries box is not open.');
      }
      return box;
    } catch (e) {
      print('Error accessing price entries box: $e');
      rethrow;
    }
  }
}

extension on HiveInterface {
  initFlutter() {}
}