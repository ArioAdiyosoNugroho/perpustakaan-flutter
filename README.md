# 📚 Flutter Library App — Template Guide

> Template lengkap untuk membangun aplikasi perpustakaan Flutter  
> berdasarkan API Laravel yang sudah ada.

---

## 🗂️ File Template yang Tersedia

| File | Isi |
|------|-----|
| `api_constants.dart` | Semua endpoint API (100% sesuai routes.php) |
| `api_client.dart` | Dio client + Auth Interceptor (auto Bearer token) |
| `session_manager.dart` | Simpan/ambil token & user secara aman |
| `models.dart` | Semua model data (User, Book, Loan, dll) |
| `services.dart` | Semua API call per fitur |
| `providers.dart` | Riverpod state management |
| `app_router.dart` | GoRouter + route names + bottom nav shell |
| `screens.dart` | Template Login, Dashboard, Book Detail |
| `main_and_app.dart` | main.dart, app.dart, theme, error handler, validators |

---

## 🚀 Langkah Setup

### 1. Buat project Flutter
```bash
flutter create library_app
cd library_app
```

### 2. Update pubspec.yaml
Salin dependencies dari `main_and_app.dart` bagian atas (komentar pubspec.yaml),  
lalu jalankan:
```bash
flutter pub get
```

### 3. Buat struktur folder
```bash
mkdir -p lib/core/{constants,network,router,theme,utils}
mkdir -p lib/data/{models,repositories,services}
mkdir -p lib/presentation/{providers,screens/{auth,dashboard,books,categories,authors,loans,bookmarks,notifications,profile,reading,admin},widgets/{common,book,loan,notification}}
mkdir -p lib/shared
mkdir -p assets/{images,icons}
```

### 4. Salin file template
Salin setiap file ke lokasi yang sesuai di struktur folder di atas.

### 5. Set base URL
Edit `lib/core/constants/api_constants.dart`:
```dart
static const String baseUrl = 'https://YOUR-DOMAIN.com/api';
```

---

## 🗺️ Peta API → Flutter

### Public (tidak perlu login)
| API Endpoint | Service | Provider |
|---|---|---|
| `GET /books` | `BookService.getBooks()` | `bookListProvider` |
| `GET /books/popular` | `BookService.getPopular()` | `popularBooksProvider` |
| `GET /books/latest` | `BookService.getLatest()` | `latestBooksProvider` |
| `GET /books/featured` | `BookService.getFeatured()` | `featuredBooksProvider` |
| `GET /books/search` | `BookService.search()` | `searchResultsProvider` |
| `GET /books/:id` | `BookService.getById()` | `bookDetailProvider(id)` |
| `GET /categories` | `CategoryService.getAll()` | `categoriesProvider` |
| `GET /authors` | `AuthorService.getAll()` | `authorsProvider` |

### Auth
| API Endpoint | Service |
|---|---|
| `POST /register` | `AuthService.register()` |
| `POST /login` | `AuthService.login()` |
| `POST /logout` | `AuthService.logout()` |
| `GET /me` | `AuthService.me()` |
| `POST /forgot-password` | `AuthService.forgotPassword()` |
| `POST /reset-password` | `AuthService.resetPassword()` |

### Authenticated (perlu Bearer token)
| Fitur | Service | Screen |
|---|---|---|
| Pinjam buku | `LoanService.requestLoan()` | `LoanRequestScreen` |
| Daftar pinjaman | `LoanService.getMyLoans()` | `LoanListScreen` |
| Kembalikan buku | `LoanService.returnBook()` | `LoanDetailScreen` |
| Toggle bookmark | `BookmarkService.toggle()` | `BookDetailScreen` |
| Notifikasi | `NotificationService.getAll()` | `NotificationScreen` |
| Profil | `ProfileService.getProfile()` | `ProfileScreen` |
| Riwayat baca | `ReadingHistoryService.getAll()` | `ReadingHistoryScreen` |

### Admin (perlu role admin)
| Fitur | Screen |
|---|---|
| Dashboard admin | `AdminDashboardScreen` |
| Kelola buku | `AdminBooksScreen` |
| Approve/reject pinjaman | `AdminLoansScreen` |
| Kelola pengguna | `AdminUsersScreen` |

---

## 📱 Screen yang Perlu Dibuat

### Priority 1 — Core
- [x] `LoginScreen` ← template tersedia
- [x] `DashboardScreen` ← template tersedia  
- [x] `BookDetailScreen` ← template tersedia
- [ ] `RegisterScreen`
- [ ] `BookListScreen`
- [ ] `BookSearchScreen`

### Priority 2 — Fitur Utama
- [ ] `LoanListScreen`
- [ ] `LoanDetailScreen`
- [ ] `LoanRequestScreen`
- [ ] `BookmarkScreen`
- [ ] `NotificationScreen`

### Priority 3 — Profil & Tambahan
- [ ] `ProfileScreen`
- [ ] `EditProfileScreen`
- [ ] `ChangePasswordScreen`
- [ ] `ReadingHistoryScreen`
- [ ] `CategoryListScreen`
- [ ] `AuthorListScreen`

### Priority 4 — Admin
- [ ] `AdminDashboardScreen`
- [ ] `AdminBooksScreen`
- [ ] `AdminLoansScreen`
- [ ] `AdminUsersScreen`

---

## 🔐 Alur Autentikasi

```
App start
   │
   ├─ SessionManager.isLoggedIn() == false
   │      └─> /login
   │
   └─ isLoggedIn == true
          ├─ user.isAdmin == true  ──> /admin (akses penuh)
          └─ user.isAdmin == false ──> / (akses user biasa)
```

GoRouter otomatis redirect berdasarkan `authProvider` state.

---

## 📦 Widget Umum yang Perlu Dibuat

```dart
// lib/presentation/widgets/common/

AppButton       - FilledButton dengan loading state
AppTextField    - TextFormField dengan style konsisten
AppLoader       - Shimmer loading placeholder
EmptyState      - Tampilan saat data kosong
ErrorState      - Tampilan saat error dengan tombol retry
BookCard        - Card buku (vertikal & horizontal)
LoanStatusBadge - Badge status pinjaman berwarna
StarRating      - Widget rating bintang
```

---

## 💡 Tips Development

1. **Mulai dari model** → pastikan `fromJson` benar sesuai response API
2. **Test service dulu** dengan `print(res.data)` sebelum parse
3. **Gunakan `ref.invalidate()`** untuk refresh data setelah aksi (loan, bookmark, dll)
4. **Handle error Dio** dengan `ApiErrorHandler.getMessage(e)` yang sudah dibuat
5. **Gunakan `Routes.xxx`** (bukan hardcode string) untuk navigasi

---

## 🧪 Cara Test API

```dart
// Di main.dart sementara, test koneksi:
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final service = BookService();
  try {
    final books = await service.getLatest();
    print('✅ API OK: ${books.length} buku');
  } catch (e) {
    print('❌ API Error: $e');
  }
  
  runApp(const ProviderScope(child: LibraryApp()));
}
```