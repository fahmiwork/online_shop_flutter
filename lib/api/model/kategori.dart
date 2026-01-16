class Kategori {
  final int id;
  final String name;
  final String image;

  Kategori({
    required this.id,
    required this.name,
    required this.image,
  });

  factory Kategori.fromJson(Map<String, dynamic> json) {
    return Kategori(
      id: json['id_categories'] ?? '',
      name: json['name_categories'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
