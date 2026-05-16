// lib/core/constants/api_constants.dart

class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://your-api-domain.com/api';

  // ── Auth ──────────────────────────────────────────────────
  static const String register           = '/register';
  static const String login              = '/login';
  static const String logout             = '/logout';
  static const String me                 = '/me';
  static const String forgotPassword     = '/forgot-password';
  static const String resetPassword      = '/reset-password';
  static const String googleRedirect     = '/auth/google';
  static const String googleCallback     = '/auth/google/callback';
  static const String resendVerification = '/email/verification-notification';

  // ── Dashboard ─────────────────────────────────────────────
  static const String dashboard      = '/dashboard';
  static const String adminDashboard = '/admin/dashboard';

  // ── Books ─────────────────────────────────────────────────
  static const String books            = '/books';
  static const String booksPopular     = '/books/popular';
  static const String booksLatest      = '/books/latest';
  static const String booksFeatured    = '/books/featured';
  static const String booksRecommended = '/books/recommended';
  static const String booksSearch      = '/books/search';
  static String bookById(int id)       => '/books/$id';
  static String bookByBarcode(String b)=> '/books/by-barcode/$b';

  // ── Categories ────────────────────────────────────────────
  static const String categories           = '/categories';
  static String categoryById(int id)       => '/categories/$id';
  static String categoryBooks(int id)      => '/categories/$id/books';

  // ── Authors ───────────────────────────────────────────────
  static const String authors              = '/authors';
  static String authorById(int id)         => '/authors/$id';
  static String authorBooks(int id)        => '/authors/$id/books';

  // ── Publishers ────────────────────────────────────────────
  static const String publishers           = '/publishers';
  static String publisherById(int id)      => '/publishers/$id';
  static String publisherBooks(int id)     => '/publishers/$id/books';

  // ── Reviews ───────────────────────────────────────────────
  static String bookReviews(int bookId)            => '/books/$bookId/reviews';
  static String bookReview(int bookId, int revId)  => '/books/$bookId/reviews/$revId';
  static const String myReviews                    = '/users/me/reviews';

  // ── Bookmarks ─────────────────────────────────────────────
  static const String bookmarks             = '/bookmarks';
  static String bookmarkCheck(int bookId)   => '/bookmarks/check/$bookId';
  static String bookmarkDelete(int bookId)  => '/bookmarks/$bookId';

  // ── Loans ─────────────────────────────────────────────────
  static const String loans                    = '/loans';
  static String loanById(int id)               => '/loans/$id';
  static String loanReturn(int id)             => '/loans/$id/return';
  static String loanCancel(int id)             => '/loans/$id/cancel';

  // ── Notifications ─────────────────────────────────────────
  static const String notifications          = '/notifications';
  static const String notificationsUnread    = '/notifications/unread-count';
  static const String notificationsReadAll   = '/notifications/read-all';
  static String notificationRead(int id)     => '/notifications/$id/read';
  static String notificationDelete(int id)   => '/notifications/$id';

  // ── Profile ───────────────────────────────────────────────
  static const String profile               = '/profile';
  static const String profileAvatar         = '/profile/avatar';
  static const String profileChangePassword = '/profile/change-password';
  static const String profileLoans          = '/profile/loans';
  static const String profileBookmarks      = '/profile/bookmarks';
  static const String profileReadingHistory = '/profile/reading-history';
  static const String profileDeleteAccount  = '/profile/account';

  // ── Reading History ───────────────────────────────────────
  static const String readingHistory              = '/reading-history';
  static const String readingHistoryCurrently     = '/reading-history/currently-reading';
  static String readingHistoryBook(int bookId)    => '/reading-history/$bookId';
  static String readingHistoryProgress(int bookId)=> '/reading-history/$bookId/progress';
  static String readingHistoryBookmark(int bookId)=> '/reading-history/$bookId/bookmark-page';

  // ── Admin: Users ──────────────────────────────────────────
  static const String adminUsers                      = '/admin/users';
  static String adminUserById(int id)                 => '/admin/users/$id';
  static String adminUserToggle(int id)               => '/admin/users/$id/toggle-active';

  // ── Admin: Loans ──────────────────────────────────────────
  static const String adminLoans                      = '/admin/loans';
  static String adminLoanApprove(int id)              => '/admin/loans/$id/approve';
  static String adminLoanReject(int id)               => '/admin/loans/$id/reject';
  static const String adminLoansCheckOverdue          = '/admin/loans/check-overdue';

  // ── Admin: Notifications ──────────────────────────────────
  static const String adminBroadcast = '/admin/notifications/broadcast';
}