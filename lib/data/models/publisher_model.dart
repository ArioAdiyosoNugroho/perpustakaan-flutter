// lib/data/models/publisher_model.dart

class PublisherModel {
  final int id;
  final String name;
  final String? address;
  final String? website;

  const PublisherModel({
    required this.id,
    required this.name,
    this.address,
    this.website,
  });

  factory PublisherModel.fromJson(Map<String, dynamic> j) => PublisherModel(
        id: j['id'],
        name: j['name'],
        address: j['address'],
        website: j['website'],
      );
}
