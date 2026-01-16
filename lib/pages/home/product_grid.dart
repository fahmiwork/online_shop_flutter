import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:toko_sandangan/api/model/produk.dart';
import 'components/products/product_card.dart';

class ProdukGrid extends StatelessWidget {
  final Future<List<Produk>> fetchProduk;

  const ProdukGrid({super.key, required this.fetchProduk});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Produk>>(
      future: fetchProduk,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: LoadingAnimationWidget.fourRotatingDots(
              color: Colors.greenAccent,
              size: 50,
            ),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Gagal memuat produk: ${snapshot.error}',
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.red),
            ),
          );
        }

        final produkList = snapshot.data;

        if (produkList == null || produkList.isEmpty) {
          return Center(
            child: Text(
              'Tidak ada produk.',
              style: GoogleFonts.poppins(fontSize: 16),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                // rapatkan jarak bawah judul
                padding: EdgeInsets.only(top: 8, bottom: 4),
                child: Text(
                  "Semua Produk",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets
                    .zero, // pastikan tidak ada padding tambahan dari GridView
                itemCount: produkList.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.68, // tetap sama
                ),
                itemBuilder: (context, index) {
                  return ProdukCard(produk: produkList[index]);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
