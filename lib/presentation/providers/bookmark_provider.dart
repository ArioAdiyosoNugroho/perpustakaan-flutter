// ============================================================
// lib/presentation/providers/bookmark_provider.dart
// ============================================================
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/bookmark_model.dart';
import '../../data/services/bookmark_service.dart';

final bookmarkServiceProvider =
    Provider<BookmarkService>((ref) => BookmarkService());

final bookmarksProvider = FutureProvider<List<BookmarkModel>>((ref) {
  return ref.read(bookmarkServiceProvider).getBookmarks();
});

final isBookmarkedProvider = FutureProvider.family<bool, int>((ref, bookId) {
  return ref.read(bookmarkServiceProvider).check(bookId);
});

