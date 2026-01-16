import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:toko_sandangan/api/model/kategori.dart';
import 'package:toko_sandangan/api/service/kategori_service.dart';
import 'package:toko_sandangan/pages/home/components/products/produk_by_kategori.dart';

class AllKategoriPage extends StatefulWidget {
  const AllKategoriPage({super.key});

  @override
  State<AllKategoriPage> createState() => _AllKategoriPageState();
}

class _AllKategoriPageState extends State<AllKategoriPage> {
  late Future<List<Kategori>> _fetchKategori;
  bool _isConnected = true;

  @override
  void initState() {
    super.initState();
    _fetchKategori = KategoriService.fetchKategori();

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
      _fetchKategori = KategoriService.fetchKategori();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Semua Kategori",
          style: TextStyle(
            color: Color(0xFF00BFA6),
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF00BFA6),
        ),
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
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: FutureBuilder<List<Kategori>>(
          future: _fetchKategori,
          builder: (context, snapshot) {
            if (!_isConnected) {
              return const Center(
                child: Text("Tidak ada koneksi internet"),
              );
            }

            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError ||
                !snapshot.hasData ||
                snapshot.data!.isEmpty) {
              return const Center(child: Text("Tidak ada kategori ditemukan."));
            }

            final kategoriList = snapshot.data!;

            return ListView.builder(
              itemCount:
                  kategoriList.length + 2, // +2 untuk header dan footer divider
              itemBuilder: (context, index) {
                if (index == 0 || index == kategoriList.length + 1) {
                  // Divider pertama (atas) dan terakhir (bawah)
                  return const Divider(thickness: 1, height: 1);
                }

                final kategori = kategoriList[index - 1];
                return Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      ListTile(
                        leading: Image.network(
                          'https://cd6513ec188a.ngrok-free.app/img/${kategori.image}',
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.image_not_supported),
                        ),
                        title: Text(kategori.name),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProdukByKategoriPage(
                                kategoriId: kategori.id,
                                kategoriName: kategori.name,
                              ),
                            ),
                          );
                        },
                      ),
                      // Divider bawah tiap item
                      const Divider(thickness: 1, height: 1),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
