// ============================================================
// lib/presentation/screens/books/book_detail_screen.dart
// ============================================================
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../providers/book_provider.dart';
import '../../providers/bookmark_provider.dart';
import '../../../data/models/book_model.dart';

class BookDetailScreen extends ConsumerWidget {
  final int bookId;
  const BookDetailScreen({super.key, required this.bookId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookAsync = ref.watch(bookDetailProvider(bookId));
    final isLoggedIn = ref.watch(isLoggedInProvider);

    return Scaffold(
      body: bookAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Gagal memuat: $e')),
        data: (book) => _BookDetailContent(book: book, isLoggedIn: isLoggedIn),
      ),
    );
  }
}

class _BookDetailContent extends ConsumerWidget {
  final BookModel book;
  final bool isLoggedIn;
  const _BookDetailContent({required this.book, required this.isLoggedIn});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarkAsync = isLoggedIn
        ? ref.watch(isBookmarkedProvider(book.id))
        : const AsyncValue.data(false);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 300,
          pinned: true,
          actions: [
            if (isLoggedIn)
              bookmarkAsync.when(
                data: (isBookmarked) => IconButton(
                  icon: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  ),
                  onPressed: () async {
                    await ref
                        .read(bookmarkServiceProvider)
                        .toggle(book.id);
                    ref.invalidate(isBookmarkedProvider(book.id));
                    ref.invalidate(bookmarksProvider);
                  },
                ),
                loading: () => const SizedBox(),
                error: (_, __) => const SizedBox(),
              ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: book.coverImage != null
                ? Image.network(book.coverImage!, fit: BoxFit.cover)
                : Container(
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.book, size: 80),
                  ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              Text(book.title,
                  style: Theme.of(context).textTheme.headlineSmall),
              if (book.author != null)
                Text(book.author!.name,
                    style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 8),
              // Rating
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 18),
                  Text(' ${book.rating?.toStringAsFixed(1) ?? "-"} '
                      '(${book.reviewsCount ?? 0} ulasan)'),
                ],
              ),
              const SizedBox(height: 8),
              // Availability badge
              Chip(
                label: Text(book.isAvailable
                    ? 'Tersedia (${book.availableCopies})'
                    : 'Tidak tersedia'),
                backgroundColor: book.isAvailable
                    ? Colors.green.shade100
                    : Colors.red.shade100,
              ),
              const SizedBox(height: 16),
              if (book.description != null) ...[
                Text('Deskripsi',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(book.description!),
                const SizedBox(height: 16),
              ],
              // Categories
              if (book.categories.isNotEmpty)
                Wrap(
                  spacing: 8,
                  children: book.categories
                      .map((c) => Chip(label: Text(c.name)))
                      .toList(),
                ),
              const SizedBox(height: 24),
              // Loan button
              if (isLoggedIn && book.isAvailable)
                FilledButton.icon(
                  icon: const Icon(Icons.library_add),
                  label: const Text('Pinjam Buku'),
                  onPressed: () {
                    // Show loan dialog or navigate to loan request
                    _showLoanDialog(context, ref);
                  },
                ),
            ]),
          ),
        ),
      ],
    );
  }

  void _showLoanDialog(BuildContext context, WidgetRef ref) {
    // TODO: Implement loan request dialog
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Pinjam Buku'),
        content: Text('Pinjam "${book.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              // ref.read(loanServiceProvider).requestLoan(bookId: book.id)
            },
            child: const Text('Konfirmasi'),
          ),
        ],
      ),
    );
  }
}
