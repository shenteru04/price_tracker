import 'package:flutter/material.dart';

class PriceEntryForm extends StatelessWidget {
  final TextEditingController priceController;
  final TextEditingController storeController;
  final TextEditingController notesController;
  final GlobalKey<FormState> formKey;
  final VoidCallback onSave;

  PriceEntryForm({
    required this.priceController,
    required this.storeController,
    required this.notesController,
    required this.formKey,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          TextFormField(
            controller: priceController,
            decoration: InputDecoration(labelText: "Price"),
            keyboardType: TextInputType.number,
            validator: (value) => value!.isEmpty ? "Enter a price" : null,
          ),
          TextFormField(
            controller: storeController,
            decoration: InputDecoration(labelText: "Store Name"),
            validator: (value) => value!.isEmpty ? "Enter a store" : null,
          ),
          TextFormField(
            controller: notesController,
            decoration: InputDecoration(labelText: "Notes (optional)"),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: onSave,
            child: Text("Save Price"),
          ),
        ],
      ),
    );
  }
}
