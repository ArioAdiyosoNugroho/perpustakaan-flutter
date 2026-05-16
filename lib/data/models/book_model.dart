// lib/data/models/book_model.dart

import 'author_model.dart';
import 'category_model.dart';
import 'publisher_model.dart';

class BookModel {
  final int id;
  final String title;
  final String isbn;
  final String? barcode;
  final String? description;
  final int? year;
  final int totalCopies;
  final int availableCopies;
  final String? coverImage;
  final double? rating;
  final int? reviewsCount;
  final bool isFeatured;
  final AuthorModel? author;
  final PublisherModel? publisher;
  final List<CategoryModel> categories;
  final DateTime? createdAt;

  const BookModel({
    required this.id,
    required this.title,
    required this.isbn,
    this.barcode,
    this.description,
    this.year,
    required this.totalCopies,
    required this.availableCopies,
    this.coverImage,
    this.rating,
    this.reviewsCount,
    required this.isFeatured,
    this.author,
    this.publisher,
    this.categories = const [],
    this.createdAt,
  });

  bool get isAvailable => availableCopies > 0;

  factory BookModel.fromJson(Map<String, dynamic> j) => BookModel(
        id: j['id'],
        title: j['title'],
        isbn: j['isbn'],
        barcode: j['barcode'],
        description: j['description'],
        year: j['year'],
        totalCopies: j['total_copies'] ?? 0,
        availableCopies: j['available_copies'] ?? 0,
        coverImage: j['cover_image'],
        rating: (j['rating'] as num?)?.toDouble(),
        reviewsCount: j['reviews_count'],
        isFeatured: j['is_featured'] ?? false,
        author: j['author'] != null ? AuthorModel.fromJson(j['author']) : null,
        publisher: j['publisher'] != null
            ? PublisherModel.fromJson(j['publisher'])
            : null,
        categories: (j['categories'] as List<dynamic>? ?? [])
            .map((c) => CategoryModel.fromJson(c))
            .toList(),
        createdAt: j['created_at'] != null
            ? DateTime.tryParse(j['created_at'])
            : null,
      );
}
