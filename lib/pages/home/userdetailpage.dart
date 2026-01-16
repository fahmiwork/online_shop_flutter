import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:toko_sandangan/pages/home/components/penilaian/input_penilaian.dart';
import 'package:toko_sandangan/pages/home/components/penilaian/list_penilaian.dart';

class UserDetailPage extends StatefulWidget {
  final int produkId;
  final int id_categories;
  final String nama;
  final String deskripsi;
  final double harga;
  final String gambar;

  const UserDetailPage({
    super.key,
    required this.produkId,
    required this.id_categories,
    required this.nama,
    required this.deskripsi,
    required this.harga,
    required this.gambar,
  });

  @override
  State<UserDetailPage> createState() => _UserDetailPageState();
}

class _UserDetailPageState extends State<UserDetailPage> {
  final GlobalKey<ListPenilaianWidgetState> _listKey = GlobalKey();

  void _onPenilaianSubmitted() {
    _listKey.currentState?.refreshPenilaian();
  }

  @override
  Widget build(BuildContext context) {
    final formatRupiah = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Detail"),
        backgroundColor: Colors.white,
        flexibleSpace: Container(),
        foregroundColor: const Color(0xFF00BFA6),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: const Color(0xFF00BFA6),
            height: 2.0,
            width: 330,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar produk
            Center(
              child: Image.network(
                'https://cd6513ec188a.ngrok-free.app/img/${widget.gambar}',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image_not_supported, size: 100),
              ),
            ),
            const SizedBox(height: 16),

            // Nama produk
            Text(
              widget.nama,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // Deskripsi
            Text(
              widget.deskripsi,
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[700]),
            ),
            const SizedBox(height: 8),

            // Harga
            Text(
              formatRupiah.format(widget.harga),
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),

            const Divider(height: 32),

            // Input penilaian
            InputPenilaianWidget(
              produkId: widget.produkId,
              onSubmitted: _onPenilaianSubmitted,
            ),

            const Divider(height: 32),

            // List penilaian
            ListPenilaianWidget(
              key: _listKey,
              produkId: widget.produkId,
            ),
          ],
        ),
      ),
    );
  }
}
