// lib/data/models/book_loan_model.dart

import 'book_model.dart';

enum LoanStatus { pending, approved, rejected, returned, overdue }

class BookLoanModel {
  final int id;
  final int userId;
  final int bookId;
  final BookModel? book;
  final LoanStatus status;
  final DateTime? loanDate;
  final DateTime? dueDate;
  final DateTime? returnDate;
  final String? notes;

  const BookLoanModel({
    required this.id,
    required this.userId,
    required this.bookId,
    this.book,
    required this.status,
    this.loanDate,
    this.dueDate,
    this.returnDate,
    this.notes,
  });

  bool get isOverdue =>
      status == LoanStatus.approved &&
      dueDate != null &&
      DateTime.now().isAfter(dueDate!);

  factory BookLoanModel.fromJson(Map<String, dynamic> j) => BookLoanModel(
        id: j['id'],
        userId: j['user_id'],
        bookId: j['book_id'],
        book: j['book'] != null ? BookModel.fromJson(j['book']) : null,
        status: LoanStatus.values.firstWhere(
          (s) => s.name == j['status'],
          orElse: () => LoanStatus.pending,
        ),
        loanDate: j['loan_date'] != null
            ? DateTime.tryParse(j['loan_date'])
            : null,
        dueDate: j['due_date'] != null
            ? DateTime.tryParse(j['due_date'])
            : null,
        returnDate: j['return_date'] != null
            ? DateTime.tryParse(j['return_date'])
            : null,
        notes: j['notes'],
      );
}
