# 📚 Flutter Library App — Project Structure

## Folder Tree

```
lib/
├── main.dart
├── app.dart
│
├── core/
│   ├── constants/
│   │   ├── api_constants.dart        ← Base URL & endpoint paths
│   │   ├── app_constants.dart        ← App-wide constants
│   │   └── storage_keys.dart         ← SharedPreferences keys
│   ├── errors/
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── network/
│   │   ├── api_client.dart           ← Dio/http client + interceptors
│   │   ├── auth_interceptor.dart     ← Auto-attach Bearer token
│   │   └── network_info.dart
│   ├── router/
│   │   └── app_router.dart           ← GoRouter / auto_route config
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── app_colors.dart
│   │   └── app_text_styles.dart
│   └── utils/
│       ├── date_formatter.dart
│       ├── validators.dart
│       └── snackbar_helper.dart
│
├── data/
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── book_model.dart
│   │   ├── author_model.dart
│   │   ├── publisher_model.dart
│   │   ├── category_model.dart
│   │   ├── book_review_model.dart
│   │   ├── book_loan_model.dart
│   │   ├── bookmark_model.dart
│   │   ├── notification_model.dart
│   │   ├── reading_history_model.dart
│   │   └── pagination_model.dart
│   ├── repositories/
│   │   ├── auth_repository.dart
│   │   ├── book_repository.dart
│   │   ├── category_repository.dart
│   │   ├── author_repository.dart
│   │   ├── publisher_repository.dart
│   │   ├── review_repository.dart
│   │   ├── loan_repository.dart
│   │   ├── bookmark_repository.dart
│   │   ├── notification_repository.dart
│   │   ├── profile_repository.dart
│   │   └── reading_history_repository.dart
│   └── services/
│       ├── auth_service.dart          ← API calls: auth
│       ├── book_service.dart          ← API calls: books
│       ├── loan_service.dart
│       ├── bookmark_service.dart
│       ├── notification_service.dart
│       ├── profile_service.dart
│       ├── review_service.dart
│       └── reading_history_service.dart
│
├── presentation/
│   ├── providers/                     ← Riverpod providers (or BLoC)
│   │   ├── auth_provider.dart
│   │   ├── book_provider.dart
│   │   ├── loan_provider.dart
│   │   ├── bookmark_provider.dart
│   │   ├── notification_provider.dart
│   │   ├── profile_provider.dart
│   │   └── reading_history_provider.dart
│   │
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   ├── register_screen.dart
│   │   │   ├── forgot_password_screen.dart
│   │   │   └── reset_password_screen.dart
│   │   ├── dashboard/
│   │   │   └── dashboard_screen.dart
│   │   ├── books/
│   │   │   ├── book_list_screen.dart
│   │   │   ├── book_detail_screen.dart
│   │   │   └── book_search_screen.dart
│   │   ├── categories/
│   │   │   ├── category_list_screen.dart
│   │   │   └── category_books_screen.dart
│   │   ├── authors/
│   │   │   ├── author_list_screen.dart
│   │   │   └── author_detail_screen.dart
│   │   ├── loans/
│   │   │   ├── loan_list_screen.dart
│   │   │   ├── loan_detail_screen.dart
│   │   │   └── loan_request_screen.dart
│   │   ├── bookmarks/
│   │   │   └── bookmark_screen.dart
│   │   ├── notifications/
│   │   │   └── notification_screen.dart
│   │   ├── profile/
│   │   │   ├── profile_screen.dart
│   │   │   ├── edit_profile_screen.dart
│   │   │   └── change_password_screen.dart
│   │   ├── reading/
│   │   │   └── reading_history_screen.dart
│   │   └── admin/
│   │       ├── admin_dashboard_screen.dart
│   │       ├── admin_books_screen.dart
│   │       ├── admin_loans_screen.dart
│   │       └── admin_users_screen.dart
│   │
│   └── widgets/
│       ├── common/
│       │   ├── app_button.dart
│       │   ├── app_text_field.dart
│       │   ├── app_loader.dart
│       │   ├── empty_state_widget.dart
│       │   └── error_widget.dart
│       ├── book/
│       │   ├── book_card.dart
│       │   ├── book_card_horizontal.dart
│       │   └── book_rating_widget.dart
│       ├── loan/
│       │   └── loan_status_badge.dart
│       └── notification/
│           └── notification_tile.dart
│
└── shared/
    ├── local_storage.dart             ← SharedPreferences wrapper
    └── session_manager.dart           ← Token & user session
```

## Packages yang Direkomendasikan (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter

  # Networking
  dio: ^5.4.0
  retrofit: ^4.1.0           # optional, generate API calls

  # State Management
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5

  # Routing
  go_router: ^13.2.0

  # Local Storage
  shared_preferences: ^2.2.2
  flutter_secure_storage: ^9.0.0   # untuk simpan token

  # JSON Serialization
  json_annotation: ^4.9.0
  freezed_annotation: ^2.4.1

  # UI
  cached_network_image: ^3.3.1
  shimmer: ^3.0.0
  flutter_svg: ^2.0.10
  lottie: ^3.1.0
  image_picker: ^1.0.7

  # Utils
  intl: ^0.19.0
  connectivity_plus: ^6.0.3
  google_sign_in: ^6.2.1

dev_dependencies:
  build_runner: ^2.4.8
  json_serializable: ^6.7.1
  freezed: ^2.4.7
  retrofit_generator: ^8.1.0
  riverpod_generator: ^2.3.11
```