import 'dart:typed_data';
import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../models/product.dart';

class AddProductScreen extends StatefulWidget {
  final Product? product;

  const AddProductScreen({Key? key, this.product}) : super(key: key);

  @override
  _AddProductScreenState createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _storeController = TextEditingController();
  Uint8List? _webImage;
  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      _nameController.text = widget.product!.name;
      _categoryController.text = widget.product!.category;
      _storeController.text = widget.product!.storeLocation; // ✅ Fixed field name
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _storeController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      if (kIsWeb) {
        _webImage = await pickedFile.readAsBytes();
      } else {
        _selectedImage = File(pickedFile.path);
      }
      setState(() {});
    }
  }

  void _addProduct() {
    if (_formKey.currentState!.validate()) {
      final product = Product(
        name: _nameController.text,
        category: _categoryController.text,
        storeLocation: _storeController.text, // ✅ Fixed field name
      );

      final productProvider = Provider.of<ProductProvider>(context, listen: false);

      if (widget.product != null) {
        productProvider.updateProduct(widget.product!, product);
      } else {
        productProvider.addProduct(product);
      }

      _nameController.clear();
      _categoryController.clear();
      _storeController.clear();
      setState(() {
        _selectedImage = null;
        _webImage = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Product saved successfully!"), duration: Duration(seconds: 2)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? "📦+Add Product" : "📦💱Update Product",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 1.2,
            fontFamily: 'Roboto',
          ),
        ),
        elevation: 4,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF15A1C4), Color(0xFF269655), Color(0xFF2EB9A2)],
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/header.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: kToolbarHeight + 20),
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white),
                      ),
                      child: kIsWeb
                          ? (_webImage != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.memory(_webImage!, fit: BoxFit.cover),
                                )
                              : Icon(Icons.add_a_photo, size: 50, color: Colors.white))
                          : (_selectedImage != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(_selectedImage!, fit: BoxFit.cover),
                                )
                              : Icon(Icons.add_a_photo, size: 50, color: Color(0xFF074B72))),
                    ),
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _nameController,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: "Product Name",
                      labelStyle: TextStyle(color: Colors.white),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                    validator: (value) => value!.isEmpty ? "Enter a product name" : null,
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _categoryController,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: "Category",
                      labelStyle: TextStyle(color: Colors.white),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                    validator: (value) => value!.isEmpty ? "Enter a category" : null,
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _storeController,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      labelText: "Store Location", // ✅ Updated label for consistency
                      labelStyle: TextStyle(color: Colors.white),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                    validator: (value) => value!.isEmpty ? "Enter a store location" : null,
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _addProduct,
                    child: Text(widget.product == null ? "Add Product" : "Update Product"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
