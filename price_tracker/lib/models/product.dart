import 'package:hive/hive.dart';

part 'product.g.dart'; // This tells Hive to generate a related file.

@HiveType(typeId: 0)
class Product {
  @HiveField(0)
  String name;

  @HiveField(1)
  String category;

  @HiveField(2)
  String storeLocation;

  Product({required this.name, required this.category, required this.storeLocation});

  // Correct getter for store location
  String get store => storeLocation;
}
