import 'dart:convert';
import 'package:login_mobile/models/app_notification.dart' show AppNotification;
import 'api_client.dart';

class NotificationService {
  Future<List<AppNotification>> getNotifications() async {
    final res = await ApiClient.get('/notifications', auth: true);
    if (res.statusCode == 200) {
      final list = jsonDecode(res.body) as List<dynamic>;
      return list.map((e) => AppNotification.fromJson(e)).toList();
    }
    throw Exception('Failed to load notifications');
  }

  Future<void> markAsRead(int id) async {
    final res = await ApiClient.post('/notifications/$id/read', auth: true);
    if (res.statusCode != 200) {
      throw Exception('Failed to mark notification as read');
    }
  }
}