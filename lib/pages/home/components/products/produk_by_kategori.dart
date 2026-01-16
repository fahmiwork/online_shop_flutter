import 'package:flutter/material.dart';
import 'package:toko_sandangan/api/model/produk.dart';
import 'package:toko_sandangan/api/service/produk_service.dart';
import 'package:toko_sandangan/pages/home/components/products/product_card.dart';

class ProdukByKategoriPage extends StatelessWidget {
  final int kategoriId;
  final String kategoriName;

  const ProdukByKategoriPage({
    super.key,
    required this.kategoriId,
    required this.kategoriName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // ignore: unnecessary_string_interpolations
        title: Text('$kategoriName'),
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
      body: FutureBuilder<List<Produk>>(
        future: ProdukService.fetchProdukByKategori(kategoriId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Terjadi kesalahan: ${snapshot.error}'),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("Tidak ada produk dalam kategori ini."),
            );
          }

          final produkList = snapshot.data!;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: produkList.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.65,
            ),
            itemBuilder: (context, index) {
              return ProdukCard(produk: produkList[index]);
            },
          );
        },
      ),
    );
  }
}
