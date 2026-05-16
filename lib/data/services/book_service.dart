// lib/data/services/book_service.dart

import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../models/book_model.dart';
import '../models/pagination_model.dart';

class BookService {
  final Dio _dio = ApiClient().dio;

  Future<PaginatedResponse<BookModel>> getBooks({
    int page = 1,
    int perPage = 15,
    String? search,
    int? categoryId,
    int? authorId,
  }) async {
    final res = await _dio.get(ApiConstants.books, queryParameters: {
      'page': page,
      'per_page': perPage,
      if (search != null) 'search': search,
      if (categoryId != null) 'category_id': categoryId,
      if (authorId != null) 'author_id': authorId,
    });
    return PaginatedResponse.fromJson(
      res.data['data'] ?? res.data,
      BookModel.fromJson,
    );
  }

  Future<List<BookModel>> getPopular() => _getList(ApiConstants.booksPopular);
  Future<List<BookModel>> getLatest() => _getList(ApiConstants.booksLatest);
  Future<List<BookModel>> getFeatured() => _getList(ApiConstants.booksFeatured);
  Future<List<BookModel>> getRecommended() =>
      _getList(ApiConstants.booksRecommended);

  Future<List<BookModel>> search(String query) async {
    final res = await _dio.get(ApiConstants.booksSearch,
        queryParameters: {'q': query});
    return _parseList(res.data);
  }

  Future<BookModel> getById(int id) async {
    final res = await _dio.get(ApiConstants.bookById(id));
    return BookModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<BookModel> findByBarcode(String barcode) async {
    final res = await _dio.get(ApiConstants.bookByBarcode(barcode));
    return BookModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<BookModel> createBook(Map<String, dynamic> data) async {
    final res = await _dio.post(ApiConstants.books, data: data);
    return BookModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<BookModel> updateBook(int id, Map<String, dynamic> data) async {
    final res = await _dio.put(ApiConstants.bookById(id), data: data);
    return BookModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<void> deleteBook(int id) async {
    await _dio.delete(ApiConstants.bookById(id));
  }

  Future<List<BookModel>> _getList(String path) async {
    final res = await _dio.get(path);
    return _parseList(res.data);
  }

  List<BookModel> _parseList(dynamic data) {
    final list = (data['data'] ?? data) as List<dynamic>;
    return list.map((j) => BookModel.fromJson(j)).toList();
  }
}
