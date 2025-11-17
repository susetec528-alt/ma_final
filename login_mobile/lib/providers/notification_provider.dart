import 'package:flutter/material.dart';
import '../models/app_notification.dart';


class NotificationProvider extends ChangeNotifier {
  final _service = NotificationService();

  List<AppNotification> notifications = [];
  bool loading = false;

  Future<void> loadNotifications() async {
    loading = true;
    notifyListeners();
    try {
      notifications = await _service.getNotifications();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> markAsRead(int id) async {
    await _service.markAsRead(id);
    final idx = notifications.indexWhere((n) => n.id == id);
    if (idx >= 0) {
      notifications[idx] = AppNotification(
        id: notifications[idx].id,
        title: notifications[idx].title,
        body: notifications[idx].body,
        isRead: true,
        createdAt: notifications[idx].createdAt,
      );
      notifyListeners();
    }
  }
  
  static NotificationService() {}
}