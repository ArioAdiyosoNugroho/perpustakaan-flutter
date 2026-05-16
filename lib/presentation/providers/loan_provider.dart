// ============================================================
// lib/presentation/providers/loan_provider.dart
// ============================================================
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/book_loan_model.dart';
import '../../data/models/pagination_model.dart';
import '../../data/services/loan_service.dart';

final loanServiceProvider = Provider<LoanService>((ref) => LoanService());

final myLoansProvider = FutureProvider<PaginatedResponse<BookLoanModel>>((ref) {
  return ref.read(loanServiceProvider).getMyLoans();
});

final loanDetailProvider =
    FutureProvider.family<BookLoanModel, int>((ref, id) {
  return ref.read(loanServiceProvider).getLoan(id);
});

