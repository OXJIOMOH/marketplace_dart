import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/products_service.dart';

class ProductsProvider with ChangeNotifier {
  final ProductsService _productsService = ProductsService();
  List<Product> _products = [];

  List<Product> get products => _products;

  // Загрузка товаров
  void loadProducts() {
    _productsService.getProducts().listen((products) {
      _products = products;
      notifyListeners(); // Уведомляем виджеты об изменении
    });
  }
}