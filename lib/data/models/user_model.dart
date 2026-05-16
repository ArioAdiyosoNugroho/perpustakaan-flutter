// lib/data/models/user_model.dart

class UserModel {
  final int id;
  final String name;
  final String email;
  final String? avatar;
  final String role;
  final bool isActive;
  final String? emailVerifiedAt;
  final DateTime? createdAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
    required this.role,
    required this.isActive,
    this.emailVerifiedAt,
    this.createdAt,
  });

  bool get isAdmin => role == 'admin';

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
        id: j['id'],
        name: j['name'],
        email: j['email'],
        avatar: j['avatar'],
        role: j['role'] ?? 'user',
        isActive: j['is_active'] ?? true,
        emailVerifiedAt: j['email_verified_at'],
        createdAt: j['created_at'] != null
            ? DateTime.tryParse(j['created_at'])
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'avatar': avatar,
        'role': role,
        'is_active': isActive,
        'email_verified_at': emailVerifiedAt,
        'created_at': createdAt?.toIso8601String(),
      };
}
