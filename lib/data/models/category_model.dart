// lib/data/models/category_model.dart

class CategoryModel {
  final int id;
  final String name;
  final String? description;
  final String? icon;
  final int? booksCount;

  const CategoryModel({
    required this.id,
    required this.name,
    this.description,
    this.icon,
    this.booksCount,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> j) => CategoryModel(
        id: j['id'],
        name: j['name'],
        description: j['description'],
        icon: j['icon'],
        booksCount: j['books_count'],
      );
}
