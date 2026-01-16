import 'package:hive/hive.dart';

part 'price_entry.g.dart';

@HiveType(typeId: 1)
class PriceEntry extends HiveObject {
  @HiveField(0)
  String productName;

  @HiveField(1)
  double price;

  @HiveField(2)
  DateTime date;

  @HiveField(3)
  String storeName;

  @HiveField(4)
  String notes;

  @HiveField(5) // ✅ Add category field
  String category;

  PriceEntry({
    required this.productName,
    required this.price,
    required this.date,
    required this.storeName,
    required this.notes,
    required this.category, // ✅ Ensure category is required
  });
}
