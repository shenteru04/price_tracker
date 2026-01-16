import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/price_provider.dart';
import '../models/price_entry.dart';

class LogPriceArchiveScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final priceProvider = Provider.of<PriceProvider>(context);
    final deletedPrices = priceProvider.deletedPrices;// ✅ Fixed getter

    return Scaffold(
      appBar: AppBar(
        title: Text("🗄️ Deleted Log Prices"),
        backgroundColor: Colors.teal,
      ),
      body: deletedPrices.isEmpty
          ? Center(
              child: Text(
                "No deleted prices available.",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            )
          : ListView.builder(
              itemCount: deletedPrices.length,
              itemBuilder: (context, index) {
                final entry = deletedPrices[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(
                        "${entry.productName} - \₱${entry.price.toStringAsFixed(2)}"),
                    subtitle: Text("Deleted from: ${entry.storeName}"),
                    trailing: IconButton(
                      icon: Icon(Icons.restore, color: Colors.green),
                      onPressed: () async {
                        await priceProvider.restorePriceEntry(entry);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Price restored successfully!"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
