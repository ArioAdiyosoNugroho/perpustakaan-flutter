// lib/data/models/reading_history_model.dart

import 'book_model.dart';

class ReadingHistoryModel {
  final int id;
  final int bookId;
  final BookModel? book;
  final int currentPage;
  final int? totalPages;
  final double progressPercent;
  final bool isCompleted;
  final List<int> bookmarkedPages;
  final DateTime? lastReadAt;

  const ReadingHistoryModel({
    required this.id,
    required this.bookId,
    this.book,
    required this.currentPage,
    this.totalPages,
    required this.progressPercent,
    required this.isCompleted,
    this.bookmarkedPages = const [],
    this.lastReadAt,
  });

  factory ReadingHistoryModel.fromJson(Map<String, dynamic> j) =>
      ReadingHistoryModel(
        id: j['id'],
        bookId: j['book_id'],
        book: j['book'] != null ? BookModel.fromJson(j['book']) : null,
        currentPage: j['current_page'] ?? 0,
        totalPages: j['total_pages'],
        progressPercent: (j['progress_percent'] as num?)?.toDouble() ?? 0.0,
        isCompleted: j['is_completed'] ?? false,
        bookmarkedPages: (j['bookmarked_pages'] as List<dynamic>? ?? [])
            .map((p) => p as int)
            .toList(),
        lastReadAt: j['last_read_at'] != null
            ? DateTime.tryParse(j['last_read_at'])
            : null,
      );
}
