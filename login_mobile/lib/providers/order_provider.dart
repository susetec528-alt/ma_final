import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/cart_item.dart';


class OrderProvider extends ChangeNotifier {
  final _service = OrderService();

  List<Order> orders = [];
  bool loading = false;

  Future<void> loadOrders() async {
    loading = true;
    notifyListeners();
    try {
      orders = await _service.getOrders();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<Order> checkout(List<CartItem> items) async {
    loading = true;
    notifyListeners();
    try {
      final order = await _service.createOrder(items);
      orders.insert(0, order);
      return order;
    } finally {
      loading = false;
      notifyListeners();
    }
  }
  
  static OrderService() {}
}