// lib/core/router/app_router.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/providers/auth_provider.dart';

// ── Screen imports (uncomment setelah membuat file-nya) ──────
// import '../../presentation/screens/auth/login_screen.dart';
// import '../../presentation/screens/auth/register_screen.dart';
// import '../../presentation/screens/auth/forgot_password_screen.dart';
// import '../../presentation/screens/dashboard/dashboard_screen.dart';
// import '../../presentation/screens/books/book_list_screen.dart';
// import '../../presentation/screens/books/book_detail_screen.dart';
// import '../../presentation/screens/books/book_search_screen.dart';
// import '../../presentation/screens/loans/loan_list_screen.dart';
// import '../../presentation/screens/loans/loan_detail_screen.dart';
// import '../../presentation/screens/bookmarks/bookmark_screen.dart';
// import '../../presentation/screens/notifications/notification_screen.dart';
// import '../../presentation/screens/profile/profile_screen.dart';
// import '../../presentation/screens/profile/edit_profile_screen.dart';
// import '../../presentation/screens/profile/change_password_screen.dart';
// import '../../presentation/screens/reading/reading_history_screen.dart';
// import '../../presentation/screens/categories/category_list_screen.dart';
// import '../../presentation/screens/categories/category_books_screen.dart';
// import '../../presentation/screens/admin/admin_dashboard_screen.dart';
// import '../../presentation/screens/admin/admin_books_screen.dart';
// import '../../presentation/screens/admin/admin_loans_screen.dart';
// import '../../presentation/screens/admin/admin_users_screen.dart';

// ── Route Names (gunakan string constants untuk menghindari typo) ──
class Routes {
  Routes._();

  static const login           = '/login';
  static const register        = '/register';
  static const forgotPassword  = '/forgot-password';
  static const resetPassword   = '/reset-password';

  static const dashboard       = '/';
  static const books           = '/books';
  static const bookDetail      = '/books/:id';
  static const bookSearch      = '/books/search';

  static const categories      = '/categories';
  static const categoryBooks   = '/categories/:id/books';

  static const authors         = '/authors';
  static const authorDetail    = '/authors/:id';

  static const loans           = '/loans';
  static const loanDetail      = '/loans/:id';

  static const bookmarks       = '/bookmarks';
  static const notifications   = '/notifications';

  static const profile         = '/profile';
  static const editProfile     = '/profile/edit';
  static const changePassword  = '/profile/change-password';
  static const readingHistory  = '/reading-history';

  static const adminDashboard  = '/admin';
  static const adminBooks      = '/admin/books';
  static const adminLoans      = '/admin/loans';
  static const adminUsers      = '/admin/users';

  // Helper: bookDetail dengan id
  static String bookDetailPath(int id) => '/books/$id';
  static String categoryBooksPath(int id) => '/categories/$id/books';
  static String authorDetailPath(int id) => '/authors/$id';
  static String loanDetailPath(int id) => '/loans/$id';
}

// ── Provider ─────────────────────────────────────────────────
final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: Routes.dashboard,
    redirect: (context, state) {
      final isLoggedIn = authState.isLoggedIn;
      final isAdmin    = authState.user?.isAdmin ?? false;

      final publicRoutes = [
        Routes.login,
        Routes.register,
        Routes.forgotPassword,
        Routes.resetPassword,
        Routes.dashboard,
        Routes.books,
        Routes.categories,
        Routes.authors,
      ];

      final onAuthPage = state.matchedLocation == Routes.login ||
          state.matchedLocation == Routes.register;

      if (!isLoggedIn && !publicRoutes.any((r) =>
          state.matchedLocation.startsWith(r.replaceAll(':id', '')))) {
        return Routes.login;
      }

      if (isLoggedIn && onAuthPage) return Routes.dashboard;

      if (state.matchedLocation.startsWith('/admin') && !isAdmin) {
        return Routes.dashboard;
      }

      return null;
    },
    routes: [
      // ── Auth ──────────────────────────────────────────
      GoRoute(
        path: Routes.login,
        name: 'login',
        builder: (context, state) => const Placeholder(), // LoginScreen()
      ),
      GoRoute(
        path: Routes.register,
        name: 'register',
        builder: (context, state) => const Placeholder(), // RegisterScreen()
      ),
      GoRoute(
        path: Routes.forgotPassword,
        name: 'forgot-password',
        builder: (context, state) => const Placeholder(), // ForgotPasswordScreen()
      ),

      // ── Main shell with bottom nav ─────────────────────
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: Routes.dashboard,
            name: 'dashboard',
            builder: (context, state) => const Placeholder(), // DashboardScreen()
          ),
          GoRoute(
            path: Routes.books,
            name: 'books',
            builder: (context, state) => const Placeholder(), // BookListScreen()
            routes: [
              GoRoute(
                path: ':id',
                name: 'book-detail',
                builder: (context, state) {
                  int.parse(state.pathParameters['id']!);
                  return const Placeholder(); // BookDetailScreen(bookId: id)
                },
              ),
            ],
          ),
          GoRoute(
            path: Routes.bookSearch,
            name: 'book-search',
            builder: (context, state) => const Placeholder(), // BookSearchScreen()
          ),
          GoRoute(
            path: Routes.categories,
            name: 'categories',
            builder: (context, state) => const Placeholder(), // CategoryListScreen()
            routes: [
              GoRoute(
                path: ':id/books',
                name: 'category-books',
                builder: (context, state) {
                  int.parse(state.pathParameters['id']!);
                  return const Placeholder(); // CategoryBooksScreen(categoryId: id)
                },
              ),
            ],
          ),
          GoRoute(
            path: Routes.loans,
            name: 'loans',
            builder: (context, state) => const Placeholder(), // LoanListScreen()
            routes: [
              GoRoute(
                path: ':id',
                name: 'loan-detail',
                builder: (context, state) {
                  int.parse(state.pathParameters['id']!);
                  return const Placeholder(); // LoanDetailScreen(loanId: id)
                },
              ),
            ],
          ),
          GoRoute(
            path: Routes.bookmarks,
            name: 'bookmarks',
            builder: (context, state) => const Placeholder(), // BookmarkScreen()
          ),
          GoRoute(
            path: Routes.notifications,
            name: 'notifications',
            builder: (context, state) => const Placeholder(), // NotificationScreen()
          ),
          GoRoute(
            path: Routes.profile,
            name: 'profile',
            builder: (context, state) => const Placeholder(), // ProfileScreen()
          ),
          GoRoute(
            path: Routes.editProfile,
            name: 'edit-profile',
            builder: (context, state) => const Placeholder(), // EditProfileScreen()
          ),
          GoRoute(
            path: Routes.changePassword,
            name: 'change-password',
            builder: (context, state) => const Placeholder(), // ChangePasswordScreen()
          ),
          GoRoute(
            path: Routes.readingHistory,
            name: 'reading-history',
            builder: (context, state) => const Placeholder(), // ReadingHistoryScreen()
          ),

          // ── Admin routes ────────────────────────────────
          GoRoute(
            path: Routes.adminDashboard,
            name: 'admin-dashboard',
            builder: (context, state) => const Placeholder(), // AdminDashboardScreen()
          ),
          GoRoute(
            path: Routes.adminBooks,
            name: 'admin-books',
            builder: (context, state) => const Placeholder(), // AdminBooksScreen()
          ),
          GoRoute(
            path: Routes.adminLoans,
            name: 'admin-loans',
            builder: (context, state) => const Placeholder(), // AdminLoansScreen()
          ),
          GoRoute(
            path: Routes.adminUsers,
            name: 'admin-users',
            builder: (context, state) => const Placeholder(), // AdminUsersScreen()
          ),
        ],
      ),
    ],
  );
});

// ── Main shell (bottom navigation bar) ───────────────────────
class MainShell extends ConsumerWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(isAdminProvider);

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (index) {
          switch (index) {
            case 0: context.go(Routes.dashboard);
            case 1: context.go(Routes.books);
            case 2: context.go(Routes.loans);
            case 3: context.go(Routes.bookmarks);
            case 4: context.go(Routes.profile);
          }
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          const NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Buku',
          ),
          const NavigationDestination(
            icon: Icon(Icons.library_books_outlined),
            selectedIcon: Icon(Icons.library_books),
            label: 'Pinjaman',
          ),
          const NavigationDestination(
            icon: Icon(Icons.bookmark_outline),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Bookmark',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}