// lib/data/services/reading_history_service.dart

import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../models/reading_history_model.dart';

class ReadingHistoryService {
  final Dio _dio = ApiClient().dio;

  Future<List<ReadingHistoryModel>> getAll() async {
    final res = await _dio.get(ApiConstants.readingHistory);
    final list = (res.data['data'] ?? res.data) as List<dynamic>;
    return list.map((j) => ReadingHistoryModel.fromJson(j)).toList();
  }

  Future<List<ReadingHistoryModel>> getCurrentlyReading() async {
    final res = await _dio.get(ApiConstants.readingHistoryCurrently);
    final list = (res.data['data'] ?? res.data) as List<dynamic>;
    return list.map((j) => ReadingHistoryModel.fromJson(j)).toList();
  }

  Future<ReadingHistoryModel> getBook(int bookId) async {
    final res = await _dio.get(ApiConstants.readingHistoryBook(bookId));
    return ReadingHistoryModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<ReadingHistoryModel> updateProgress({
    required int bookId,
    required int currentPage,
    int? totalPages,
  }) async {
    final res = await _dio.post(
      ApiConstants.readingHistoryProgress(bookId),
      data: {
        'current_page': currentPage,
        if (totalPages != null) 'total_pages': totalPages,
      },
    );
    return ReadingHistoryModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<void> togglePageBookmark(int bookId, int page) async {
    await _dio.post(
      ApiConstants.readingHistoryBookmark(bookId),
      data: {'page': page},
    );
  }

  Future<void> delete(int bookId) async {
    await _dio.delete(ApiConstants.readingHistoryBook(bookId));
  }
}
