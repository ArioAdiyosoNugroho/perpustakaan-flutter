// lib/data/models/bookmark_model.dart

import 'book_model.dart';

class BookmarkModel {
  final int id;
  final int bookId;
  final BookModel? book;
  final DateTime? createdAt;

  const BookmarkModel({
    required this.id,
    required this.bookId,
    this.book,
    this.createdAt,
  });

  factory BookmarkModel.fromJson(Map<String, dynamic> j) => BookmarkModel(
        id: j['id'],
        bookId: j['book_id'],
        book: j['book'] != null ? BookModel.fromJson(j['book']) : null,
        createdAt: j['created_at'] != null
            ? DateTime.tryParse(j['created_at'])
            : null,
      );
}
