import 'package:flutter/material.dart';
import '../models/product.dart';
import '../utils/mock_data.dart';

class ProductProvider extends ChangeNotifier {
  final List<Product> _products = mockProducts;

  List<Product> get products => List.unmodifiable(_products);

  List<Product> featured() => _products.where((p) => p.isFeatured).toList();

  Product findById(String id) =>
      _products.firstWhere((p) => p.id == id, orElse: () => _products.first);

  void addProduct(Product p) {
    _products.insert(0, p);
    notifyListeners();
  }
}
