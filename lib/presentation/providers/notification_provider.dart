// ============================================================
// lib/presentation/providers/notification_provider.dart
// ============================================================
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/notification_model.dart';
import '../../data/services/notification_service.dart';

final notificationServiceProvider =
    Provider<NotificationService>((ref) => NotificationService());

final notificationsProvider = FutureProvider<List<NotificationModel>>((ref) {
  return ref.read(notificationServiceProvider).getAll();
});

final unreadCountProvider = FutureProvider<int>((ref) {
  return ref.read(notificationServiceProvider).getUnreadCount();
});