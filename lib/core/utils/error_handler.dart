import 'package:dio/dio.dart';
 
class ApiErrorHandler {
  static String getMessage(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      // Laravel biasanya return { message: "...", errors: {...} }
      if (data is Map) {
        return data['message']?.toString() ?? _fromStatusCode(error);
      }
      return _fromStatusCode(error);
    }
    return error.toString();
  }
 
  static String _fromStatusCode(DioException e) {
    switch (e.response?.statusCode) {
      case 401: return 'Sesi berakhir. Silakan login kembali.';
      case 403: return 'Akses ditolak.';
      case 404: return 'Data tidak ditemukan.';
      case 422: return 'Data tidak valid.';
      case 429: return 'Terlalu banyak permintaan. Coba lagi nanti.';
      case 500: return 'Kesalahan server. Coba lagi nanti.';
      default:  return 'Terjadi kesalahan. Coba lagi.';
    }
  }
 
  // Extract validation errors dari Laravel
  static Map<String, String> getValidationErrors(Object error) {
    if (error is DioException && error.response?.statusCode == 422) {
      final data = error.response?.data;
      if (data is Map && data['errors'] is Map) {
        return (data['errors'] as Map).map(
          (key, value) => MapEntry(
            key.toString(),
            (value as List).first.toString(),
          ),
        );
      }
    }
    return {};
  }
}