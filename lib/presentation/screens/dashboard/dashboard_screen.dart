

// ============================================================
// lib/presentation/screens/dashboard/dashboard_screen.dart
// ============================================================
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';
import '../../providers/book_provider.dart';
import '../../../core/router/app_router.dart';
import '../../../data/models/book_model.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final featuredAsync  = ref.watch(featuredBooksProvider);
    final popularAsync   = ref.watch(popularBooksProvider);
    final latestAsync    = ref.watch(latestBooksProvider);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('📚 Perpustakaan'),
            if (user != null)
              Text('Halo, ${user.name.split(' ').first}!',
                  style: const TextStyle(fontSize: 12)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push(Routes.bookSearch),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.push(Routes.notifications),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(featuredBooksProvider);
          ref.invalidate(popularBooksProvider);
          ref.invalidate(latestBooksProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _BookSection(
              title: 'Buku Unggulan',
              asyncBooks: featuredAsync,
              onTapAll: () => context.go(Routes.books),
            ),
            const SizedBox(height: 24),
            _BookSection(
              title: 'Paling Populer',
              asyncBooks: popularAsync,
              onTapAll: () => context.go(Routes.books),
            ),
            const SizedBox(height: 24),
            _BookSection(
              title: 'Baru Ditambahkan',
              asyncBooks: latestAsync,
              onTapAll: () => context.go(Routes.books),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookSection extends StatelessWidget {
  final String title;
  final AsyncValue<List<BookModel>> asyncBooks;
  final VoidCallback onTapAll;

  const _BookSection({
    required this.title,
    required this.asyncBooks,
    required this.onTapAll,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            TextButton(onPressed: onTapAll, child: const Text('Lihat semua')),
          ],
        ),
        const SizedBox(height: 8),
        asyncBooks.when(
          loading: () => const SizedBox(
            height: 180,
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => Text('Error: $e'),
          data: (books) => SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: books.length,
              itemBuilder: (context, i) => _BookCard(book: books[i]),
            ),
          ),
        ),
      ],
    );
  }
}

class _BookCard extends StatelessWidget {
  final BookModel book;
  const _BookCard({required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(Routes.bookDetailPath(book.id)),
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: book.coverImage != null
                  ? Image.network(book.coverImage!,
                      height: 130, width: 120, fit: BoxFit.cover)
                  : Container(
                      height: 130,
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.book),
                    ),
            ),
            const SizedBox(height: 4),
            Text(
              book.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}