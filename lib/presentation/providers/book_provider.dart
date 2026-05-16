// ============================================================
// lib/presentation/providers/book_provider.dart
// ============================================================
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/book_model.dart';
import '../../data/services/book_service.dart';

final bookServiceProvider = Provider<BookService>((ref) => BookService());

// Single book detail
final bookDetailProvider = FutureProvider.family<BookModel, int>((ref, id) {
  return ref.read(bookServiceProvider).getById(id);
});

// Listed books
final popularBooksProvider = FutureProvider<List<BookModel>>((ref) {
  return ref.read(bookServiceProvider).getPopular();
});

final latestBooksProvider = FutureProvider<List<BookModel>>((ref) {
  return ref.read(bookServiceProvider).getLatest();
});

final featuredBooksProvider = FutureProvider<List<BookModel>>((ref) {
  return ref.read(bookServiceProvider).getFeatured();
});

final recommendedBooksProvider = FutureProvider<List<BookModel>>((ref) {
  return ref.read(bookServiceProvider).getRecommended();
});

// Search
final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = FutureProvider<List<BookModel>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) return Future.value([]);
  return ref.read(bookServiceProvider).search(query);
});

