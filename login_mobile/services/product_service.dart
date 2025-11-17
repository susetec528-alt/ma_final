import 'dart:convert';
import 'package:login_mobile/models/category.dart';
import 'package:login_mobile/models/product.dart';
import 'api_client.dart';

class ProductService {
  Future<List<Category>> getCategories() async {
    final res = await ApiClient.get('/categories');
    if (res.statusCode == 200) {
      final list = jsonDecode(res.body) as List<dynamic>;
      return list.map((e) => Category.fromJson(e)).toList();
    }
    throw Exception('Failed to load categories');
  }

  Future<List<Product>> getProducts({int? categoryId, String? search}) async {
    final params = <String, String>{};
    if (categoryId != null) params['category_id'] = '$categoryId';
    if (search != null && search.isNotEmpty) params['search'] = search;

    final res = await ApiClient.get('/products', params: params);
    if (res.statusCode == 200) {
      final list = jsonDecode(res.body) as List<dynamic>;
      return list.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception('Failed to load products');
  }
}