class Produk {
  final int id;
  final int idCategories;
  final String nama;
  final double harga;
  final String deskripsi;
  final String gambar;
  final double? rataRating; // nullable kalau tidak semua produk ada rating
  final String? komentar; // nullable juga

  Produk({
    required this.id,
    required this.idCategories,
    required this.nama,
    required this.harga,
    required this.deskripsi,
    required this.gambar,
    this.rataRating,
    this.komentar,
  });

  factory Produk.fromJson(Map<String, dynamic> json) {
    return Produk(
      id: json['id'] != null ? int.parse(json['id'].toString()) : 0,
      idCategories: json['id_categories'] != null
          ? int.parse(json['id_categories'].toString())
          : 0,
      nama: json['nama'] ?? '',
      harga: json['harga'] != null
          ? double.tryParse(json['harga'].toString()) ?? 0.0
          : 0.0,
      deskripsi: json['deskripsi'] ?? '',
      gambar: json['gambar'] ?? '',
      rataRating: json['rata_rating'] != null
          ? double.tryParse(json['rata_rating'].toString())
          : null,
      komentar: json['komentar'], // tetap nullable
    );
  }
}
