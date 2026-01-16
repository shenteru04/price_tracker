import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/price_provider.dart';
import '../models/price_entry.dart';
import 'log_price_archive_screen.dart';

class ComparePricesScreen extends StatefulWidget {
  @override
  _ComparePricesScreenState createState() => _ComparePricesScreenState();
}

class _ComparePricesScreenState extends State<ComparePricesScreen> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final priceProvider = Provider.of<PriceProvider>(context);
    List<PriceEntry> priceEntries = List.from(priceProvider.priceEntries);

    // Sort prices by product and store
    priceEntries.sort((a, b) => a.price.compareTo(b.price));

    // Filter list based on search query
    List<PriceEntry> filteredEntries = priceEntries.where((entry) {
      return entry.productName.toLowerCase().contains(searchQuery.toLowerCase()) ||
            entry.storeName.toLowerCase().contains(searchQuery.toLowerCase()) ||
            entry.price.toString().contains(searchQuery) ||
            entry.category.toLowerCase().contains(searchQuery.toLowerCase()); // ✅ Now category exists
    }).toList();


    return Scaffold(
      appBar: AppBar(
        title: Text(
          "💲 Prices",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 1.2,
            fontFamily: 'Roboto',
          ),
        ),
        actions: [
          // Search Field
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: SizedBox(
              width: 180,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search...",
                  labelStyle: TextStyle(color: Colors.white), // Label text white
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white, width: 2),
                        ),
                  hintStyle: TextStyle(color: Colors.white70),
                  border: InputBorder.none,
                ),
                style: TextStyle(color: Colors.white),
                onChanged: (query) {
                  setState(() {
                    searchQuery = query;
                  });
                },
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.archive, color: Colors.white), // ✅ Archive button
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LogPriceArchiveScreen()),
              );
            },
          ),
        ],
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.3),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 21, 161, 196),
                Color.fromARGB(255, 38, 150, 85),
                Color.fromARGB(255, 46, 185, 162),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/header.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: ListView.builder(
          padding: EdgeInsets.only(top: 80),
          itemCount: filteredEntries.length,
          itemBuilder: (context, index) {
            final entry = filteredEntries[index];
            return Dismissible(
              key: Key(entry.key.toString()),
              direction: DismissDirection.endToStart,
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: EdgeInsets.only(right: 20),
                child: Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (direction) async {
                await priceProvider.removePriceEntry(entry);
                setState(() {});
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Price entry moved to archive")),
                );
              },
              child: Card(
                margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                elevation: 4,
                child: ListTile(
                  title: Text(entry.productName),
                  subtitle:
                      Text("${entry.storeName} - \₱${entry.price.toStringAsFixed(2)}"),
                  trailing:
                      Text(entry.date.toLocal().toString().split(' ')[0]),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
