import 'package:flutter/material.dart';

class AssetForm extends StatefulWidget {
  const AssetForm({super.key});

  @override
  State<AssetForm> createState() => _AssetFormState();
}

class _AssetFormState extends State<AssetForm> {
  final nameController = TextEditingController();
  final stockController = TextEditingController();
  String? selectedCategory;

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Asset Form Page"),
      ),
    );
  }
}