// lib/data/services/loan_service.dart

import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/api_client.dart';
import '../models/book_loan_model.dart';
import '../models/pagination_model.dart';

class LoanService {
  final Dio _dio = ApiClient().dio;

  Future<PaginatedResponse<BookLoanModel>> getMyLoans({int page = 1}) async {
    final res = await _dio.get(ApiConstants.loans,
        queryParameters: {'page': page});
    return PaginatedResponse.fromJson(
        res.data['data'] ?? res.data, BookLoanModel.fromJson);
  }

  Future<BookLoanModel> getLoan(int id) async {
    final res = await _dio.get(ApiConstants.loanById(id));
    return BookLoanModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<BookLoanModel> requestLoan({
    required int bookId,
    String? notes,
  }) async {
    final res = await _dio.post(ApiConstants.loans, data: {
      'book_id': bookId,
      if (notes != null) 'notes': notes,
    });
    return BookLoanModel.fromJson(res.data['data'] ?? res.data);
  }

  Future<void> returnBook(int loanId) async {
    await _dio.post(ApiConstants.loanReturn(loanId));
  }

  Future<void> cancelLoan(int loanId) async {
    await _dio.post(ApiConstants.loanCancel(loanId));
  }

  Future<PaginatedResponse<BookLoanModel>> adminGetLoans({
    int page = 1,
    String? status,
  }) async {
    final res = await _dio.get(ApiConstants.adminLoans, queryParameters: {
      'page': page,
      if (status != null) 'status': status,
    });
    return PaginatedResponse.fromJson(
        res.data['data'] ?? res.data, BookLoanModel.fromJson);
  }

  Future<void> approveLoan(int id) async =>
      _dio.post(ApiConstants.adminLoanApprove(id));
  Future<void> rejectLoan(int id) async =>
      _dio.post(ApiConstants.adminLoanReject(id));
}
