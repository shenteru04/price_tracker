import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/price_provider.dart';
import '../providers/product_provider.dart';
import '../models/price_entry.dart';
import '../models/product.dart';

class LogPriceScreen extends StatefulWidget {
  @override
  _LogPriceScreenState createState() => _LogPriceScreenState();
}

class _LogPriceScreenState extends State<LogPriceScreen> {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController();
  final _notesController = TextEditingController();
  Product? _selectedProduct;
  String? _storeName; // ✅ Store name variable

  @override
  Widget build(BuildContext context) {
    final priceProvider = Provider.of<PriceProvider>(context, listen: false);
    final productProvider = Provider.of<ProductProvider>(context);
    final products = productProvider.products;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "📄 Log Price",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 1.2,
            fontFamily: 'Roboto',
          ),
        ),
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
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(15),
          ),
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
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                SizedBox(height: kToolbarHeight + 40),
                FutureBuilder(
                  future: Future.delayed(Duration(milliseconds: 500)),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (products.isEmpty) {
                      return Text("No products available",
                          style: TextStyle(color: Colors.red));
                    }

                    return DropdownButtonFormField<Product>(
                      value: _selectedProduct,
                      decoration: InputDecoration(
                        labelText: "Select Product",
                        labelStyle: TextStyle(color: Colors.white),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white, width: 2),
                        ),
                      ),
                      items: products.map((product) {
                        return DropdownMenuItem(
                          value: product,
                          child: Text(product.name),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedProduct = value;
                          _storeName = value?.storeLocation ?? "Unknown Store"; // ✅ Correct assignment
                        });
                      },
                      validator: (value) =>
                          value == null ? "Select a product" : null,
                    );
                  },
                ),
                SizedBox(height: 16),
                TextFormField(
                  controller: _priceController,
                  decoration: InputDecoration(
                    labelText: "Price",
                    labelStyle: TextStyle(color: Colors.white),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) return "Enter a price";
                    try {
                      double.parse(value);
                    } catch (e) {
                      return "Enter a valid number";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),
                // ✅ Store Name Display
                if (_storeName != null && _storeName!.isNotEmpty)
                  Text(
                    "Store: $_storeName",
                    style: TextStyle(fontSize: 16, color: Colors.white,),
                  ),
                SizedBox(height: 16),
                TextFormField(
                  controller: _notesController,
                  decoration: InputDecoration(
                    labelText: "Notes (optional)",
                    labelStyle: TextStyle(color: Colors.white),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 2),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      try {
                        final newEntry = PriceEntry(
                          productName: _selectedProduct!.name,
                          category: _selectedProduct!.category,
                          price: double.parse(_priceController.text),
                          date: DateTime.now(),
                          storeName: _storeName ?? "Unknown", // ✅ Store name auto-filled
                          notes: _notesController.text,
                        );

                        await priceProvider.addPriceEntry(newEntry);

                        setState(() {
                          _priceController.clear();
                          _notesController.clear();
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("✅ Price saved successfully!"),
                            backgroundColor: Colors.green,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("❌ Error saving price: $e"),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  child: Text("Save Price"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
