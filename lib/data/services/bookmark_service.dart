// lib/data/services/bookmark_service.dart

import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../models/bookmark_model.dart';

class BookmarkService {
  final Dio _dio = ApiClient().dio;

  Future<List<BookmarkModel>> getBookmarks() async {
    final res = await _dio.get(ApiConstants.bookmarks);
    final list = (res.data['data'] ?? res.data) as List<dynamic>;
    return list.map((j) => BookmarkModel.fromJson(j)).toList();
  }

  Future<bool> toggle(int bookId) async {
    final res = await _dio.post(ApiConstants.bookmarks,
        data: {'book_id': bookId});
    return res.data['bookmarked'] ?? false;
  }

  Future<bool> check(int bookId) async {
    final res = await _dio.get(ApiConstants.bookmarkCheck(bookId));
    return res.data['bookmarked'] ?? false;
  }

  Future<void> remove(int bookId) async {
    await _dio.delete(ApiConstants.bookmarkDelete(bookId));
  }
}
