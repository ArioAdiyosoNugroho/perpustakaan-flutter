// lib/data/services/notification_service.dart

import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../models/notification_model.dart';

class NotificationService {
  final Dio _dio = ApiClient().dio;

  Future<List<NotificationModel>> getAll() async {
    final res = await _dio.get(ApiConstants.notifications);
    final list = (res.data['data'] ?? res.data) as List<dynamic>;
    return list.map((j) => NotificationModel.fromJson(j)).toList();
  }

  Future<int> getUnreadCount() async {
    final res = await _dio.get(ApiConstants.notificationsUnread);
    return res.data['count'] ?? res.data['unread_count'] ?? 0;
  }

  Future<void> markAsRead(String id) async {
    await _dio.post(ApiConstants.notificationRead(int.parse(id)));
  }

  Future<void> markAllAsRead() async {
    await _dio.post(ApiConstants.notificationsReadAll);
  }

  Future<void> delete(String id) async {
    await _dio.delete(ApiConstants.notificationDelete(int.parse(id)));
  }

  Future<void> deleteAll() async {
    await _dio.delete(ApiConstants.notifications);
  }
}
