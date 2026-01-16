import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/price_provider.dart';
import '../providers/product_provider.dart';
import '../screens/add_product_screen.dart';
import '../screens/compare_prices_screen.dart';
import '../screens/log_price_screen.dart';
import '../screens/price_trends_screen.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Define the different pages for navigation
  final List<Widget> _pages = [
    ProductListScreen(),      // Home: List of products
    AddProductScreen(),       // Add Product screen
    LogPriceScreen(),         // Log Price screen
    ComparePricesScreen(),    // Compare Prices screen
    PriceTrendsScreen(),      // Price Trends screen
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text(
    "📈 Price Tracker",
    style: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w900,
      color: Colors.white,
      letterSpacing: 1.2,
      fontFamily: 'Roboto',
    ),
  ),
  centerTitle: true,
  elevation: 4,
  backgroundColor: Colors.transparent, // Make the background transparent
  flexibleSpace: Stack(
    children: [
      Positioned.fill(
        child: Image.asset(
          'images/bg.jpg', // Replace with your image path
          fit: BoxFit.cover, // Ensures the image covers the entire AppBar
        ),
      ),
      Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.3), Colors.transparent], // Optional: Adds readability
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
    ],
  ),
),

      body: AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        child: Container(
          key: ValueKey<int>(_selectedIndex), // Ensures smooth transitions
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("images/header.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: _pages[_selectedIndex],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed, // Ensures all icons and labels are visible
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: "Add Product"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Log Price"),
          BottomNavigationBarItem(icon: Icon(Icons.compare), label: "Compare Prices"),
          BottomNavigationBarItem(icon: Icon(Icons.trending_up), label: "Trends"),
        ],
      ),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final products = productProvider.products;

    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9), // Light background
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: products.isEmpty
          ? Center(
              child: Text(
                "No items added",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
            )
          : ListView.builder(
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  elevation: 3,
                  child: ListTile(
                    title: Text(product.name,
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                        "Category: ${product.category} | Store: ${product.storeLocation}"),
                    trailing: IconButton(
                      icon: Icon(Icons.edit, color: Colors.blue),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AddProductScreen(product: product),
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




