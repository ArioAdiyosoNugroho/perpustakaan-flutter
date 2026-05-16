// lib/data/models/book_review_model.dart

class BookReviewModel {
  final int id;
  final int bookId;
  final int userId;
  final String? userName;
  final String? userAvatar;
  final int rating;
  final String? comment;
  final DateTime? createdAt;

  const BookReviewModel({
    required this.id,
    required this.bookId,
    required this.userId,
    this.userName,
    this.userAvatar,
    required this.rating,
    this.comment,
    this.createdAt,
  });

  factory BookReviewModel.fromJson(Map<String, dynamic> j) => BookReviewModel(
        id: j['id'],
        bookId: j['book_id'],
        userId: j['user_id'],
        userName: j['user']?['name'],
        userAvatar: j['user']?['avatar'],
        rating: j['rating'],
        comment: j['comment'],
        createdAt: j['created_at'] != null
            ? DateTime.tryParse(j['created_at'])
            : null,
      );
}
