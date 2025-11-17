import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';


class ProductProvider extends ChangeNotifier {
  final _service = ProductService();

  List<Category> categories = [];
  List<Product> products = [];
  bool loading = false;
  int? selectedCategoryId;

  Future<void> loadCategories() async {
    loading = true;
    notifyListeners();
    try {
      categories = await _service.getCategories();
      if (categories.isNotEmpty) {
        selectedCategoryId = categories.first.id;
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> loadProducts({int? categoryId, String? search}) async {
    loading = true;
    notifyListeners();
    try {
      products =
          await _service.getProducts(categoryId: categoryId, search: search);
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void selectCategory(int? id) {
    selectedCategoryId = id;
    notifyListeners();
  }
  
  static ProductService() {}
}