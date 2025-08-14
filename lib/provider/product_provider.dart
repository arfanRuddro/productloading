import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommercebatch/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _product = [];

  List<Product> get product => _product;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  String _selectedCategory = 'All';
  String get selectedCategory => _selectedCategory;
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }



  Future fetchProduct() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("products")
        .get();

    _product = snapshot.docs
        .map((value) => Product.fromjson(value.data()))
        .toList();
    notifyListeners();
  }
}