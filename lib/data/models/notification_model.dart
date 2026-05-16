// lib/data/models/notification_model.dart

class NotificationModel {
  final String id;
  final String type;
  final String title;
  final String body;
  final Map<String, dynamic>? data;
  final bool isRead;
  final DateTime? readAt;
  final DateTime? createdAt;

  const NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.data,
    required this.isRead,
    this.readAt,
    this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> j) =>
      NotificationModel(
        id: j['id'],
        type: j['type'] ?? '',
        title: j['data']?['title'] ?? '',
        body: j['data']?['body'] ?? '',
        data: j['data'],
        isRead: j['read_at'] != null,
        readAt: j['read_at'] != null ? DateTime.tryParse(j['read_at']) : null,
        createdAt: j['created_at'] != null
            ? DateTime.tryParse(j['created_at'])
            : null,
      );
}
