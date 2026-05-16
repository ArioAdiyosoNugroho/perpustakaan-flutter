// lib/data/models/author_model.dart

class AuthorModel {
  final int id;
  final String name;
  final String? bio;
  final String? photo;
  final int? booksCount;

  const AuthorModel({
    required this.id,
    required this.name,
    this.bio,
    this.photo,
    this.booksCount,
  });

  factory AuthorModel.fromJson(Map<String, dynamic> j) => AuthorModel(
        id: j['id'],
        name: j['name'],
        bio: j['bio'],
        photo: j['photo'],
        booksCount: j['books_count'],
      );
}
