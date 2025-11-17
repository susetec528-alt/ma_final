import 'dart:convert';
import 'package:login_mobile/models/cart_item.dart';
import 'package:login_mobile/models/order.dart' show Order;
import 'api_client.dart';

class OrderService {
  Future<List<Order>> getOrders() async {
    final res = await ApiClient.get('/orders', auth: true);
    if (res.statusCode == 200) {
      final list = jsonDecode(res.body) as List<dynamic>;
      return list.map((e) => Order.fromJson(e)).toList();
    }
    throw Exception('Failed to load orders');
  }

  Future<Order> createOrder(List<CartItem> cartItems) async {
    final body = {
      'items': cartItems.map((e) => e.toOrderJson()).toList(),
    };

    final res = await ApiClient.post('/orders', body: body, auth: true);
    if (res.statusCode == 200 || res.statusCode == 201) {
      return Order.fromJson(jsonDecode(res.body));
    }
    throw Exception('Checkout failed: ${res.body}');
  }
}
