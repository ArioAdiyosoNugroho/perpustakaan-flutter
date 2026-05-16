// lib/data/models/pagination_model.dart

class PaginatedResponse<T> {
  final List<T> data;
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;

  const PaginatedResponse({
    required this.data,
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
  });

  bool get hasNextPage => currentPage < lastPage;

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> j,
    T Function(Map<String, dynamic>) fromItem,
  ) {
    return PaginatedResponse(
      data: (j['data'] as List<dynamic>)
          .map((item) => fromItem(item as Map<String, dynamic>))
          .toList(),
      currentPage: j['current_page'] ?? 1,
      lastPage: j['last_page'] ?? 1,
      total: j['total'] ?? 0,
      perPage: j['per_page'] ?? 15,
    );
  }
}
