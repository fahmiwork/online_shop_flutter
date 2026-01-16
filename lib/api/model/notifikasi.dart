class NotifikasiModel {
  final String title;
  final String body;
  final String link;
  final String time;

  final int produkId;
  final int id_categories;
  final String nama;
  final String deskripsi;
  final double harga;
  final String gambar;
  final String kategoriName;

  NotifikasiModel({
    required this.title,
    required this.body,
    required this.link,
    required this.time,
    required this.produkId,
    required this.id_categories,
    required this.nama,
    required this.deskripsi,
    required this.harga,
    required this.gambar,
    required this.kategoriName,
  });

  factory NotifikasiModel.fromJson(Map<String, dynamic> json) {
    return NotifikasiModel(
      title: json['judul'],
      body: json['pesan'],
      link: json['link'],
      time: json['created_at']?.toString().substring(0, 10) ?? '-',
      produkId: json['produkId'] ?? 0,
      id_categories: json['id_categories'] ?? 0,
      nama: json['nama'] ?? '',
      deskripsi: json['deskripsi'] ?? '',
      harga: double.tryParse(json['harga'].toString()) ?? 0.0,
      gambar: json['gambar'] ?? '',
      kategoriName: json['kategoriName'] ?? '',
    );
  }
}
