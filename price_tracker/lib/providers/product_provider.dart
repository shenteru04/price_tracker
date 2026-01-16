import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  late Box<Product> _productsBox;

  ProductProvider() {
    _init();
  }

  Future<void> _init() async {
    _productsBox = Hive.box<Product>('products');
    notifyListeners(); // Ensure UI updates
  }

  List<Product> get products => _productsBox.values.toList();

  void addProduct(Product product) {
    _productsBox.add(product); // Hive assigns an auto-increment key
    notifyListeners();
  }

  void updateProduct(Product oldProduct, Product newProduct) {
    final key = _productsBox.keys.firstWhere(
      (k) => _productsBox.get(k) == oldProduct,
      orElse: () => null, // Returns null if product not found
    );

    if (key != null) {
      _productsBox.put(key, newProduct); // Update product using its key
      notifyListeners();
    }
  }
}
