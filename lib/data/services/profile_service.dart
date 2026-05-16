// lib/data/services/profile_service.dart

import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../models/user_model.dart';

class ProfileService {
  final Dio _dio = ApiClient().dio;

  Future<UserModel> getProfile() async {
    final res = await _dio.get(ApiConstants.profile);
    return UserModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    final res = await _dio.put(ApiConstants.profile, data: data);
    return UserModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<String> uploadAvatar(String filePath) async {
    final formData = FormData.fromMap({
      'avatar': await MultipartFile.fromFile(filePath),
    });
    final res = await _dio.post(ApiConstants.profileAvatar, data: formData);
    return res.data['avatar_url'];
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) async {
    await _dio.post(ApiConstants.profileChangePassword, data: {
      'current_password': currentPassword,
      'new_password': newPassword,
      'new_password_confirmation': newPasswordConfirmation,
    });
  }

  Future<void> deleteAccount() async {
    await _dio.delete(ApiConstants.profileDeleteAccount);
  }
}
