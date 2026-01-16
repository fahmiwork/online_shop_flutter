import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:toko_sandangan/api/model/produk.dart';
import 'package:toko_sandangan/api/service/produk_service.dart';
import 'package:toko_sandangan/pages/home/components/ads_sliders.dart';
import 'package:toko_sandangan/pages/home/home_app_bar.dart';
import 'package:toko_sandangan/pages/home/components/kategori/kategori_card_row.dart';
import 'package:toko_sandangan/pages/home/product_grid.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  late Future<List<Produk>> fetchproduk;
  bool _isConnected = true;

  @override
  void initState() {
    super.initState();
    fetchproduk = ProdukService.fetchProduk();

    // Cek koneksi internet
    Connectivity().onConnectivityChanged.listen((result) {
      setState(() {
        // ignore: unrelated_type_equality_checks
        _isConnected = result != ConnectivityResult.none;
        if (_isConnected) {
          _refreshData();
        }
      });
    });
  }

  Future<void> _refreshData() async {
    setState(() {
      fetchproduk = ProdukService.fetchProduk();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: const HomeAppBar(),
      body: RefreshIndicator(
        backgroundColor: const Color.fromARGB(255, 1, 199, 156),
        color: Colors.white,
        onRefresh: _refreshData,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 10),
          children: [
            // Container untuk Ads + Kategori dengan background gradasi
            Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 0, 211, 176), // Biru muda
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  AdsSlider(),
                  SizedBox(height: 20),
                  KategoriCardRow(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Grid Produk
            ProdukGrid(fetchProduk: fetchproduk),
          ],
        ),
      ),
    );
  }
}
