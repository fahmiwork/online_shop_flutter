import 'package:flutter/material.dart';
import 'package:toko_sandangan/api/model/produk.dart';
import 'package:toko_sandangan/api/service/produk_service.dart';
import 'package:toko_sandangan/pages/home/productlistpage.dart'; // Import halaman list produk

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  SearchPageState createState() => SearchPageState();
}

class SearchPageState extends State<SearchPage> {
  TextEditingController searchController = TextEditingController();
  List<Produk> allProduk = [];
  List<Produk> searchResults = [];
  String _searchText = "";

  late Future<List<Produk>> _fetchproduk;

  @override
  void initState() {
    super.initState();
    _fetchproduk = ProdukService.fetchProduk();
    _fetchproduk.then((produkList) {
      setState(() {
        allProduk = produkList;
        searchResults = allProduk;
      });
    });
  }

  // Fungsi untuk menampilkan hasil pencarian berdasarkan input yang diberikan
  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        searchResults = allProduk;
      } else {
        searchResults = allProduk
            .where((produk) =>
                produk.nama.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // Kembali ke halaman sebelumnya
          },
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [
            Colors.greenAccent,
            Color.fromARGB(255, 4, 31, 90)
          ])),
        ),
        title: SizedBox(
          height: 40,
          child: TextField(
            textAlignVertical: TextAlignVertical.bottom,
            textAlign: TextAlign.start,
            controller: searchController,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Cari produk',
              prefixIcon: const Icon(Icons.search,
                  color: Color.fromARGB(255, 36, 3, 90)),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              suffixIcon: _searchText.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, color: Colors.grey),
                      iconSize: 16,
                      onPressed: () {
                        setState(() {
                          _searchText = "";
                          searchController.clear();
                          _onSearchChanged('');
                        });
                      },
                    )
                  : null,
            ),
            onChanged: (value) {
              setState(() {
                _searchText = value;
              });
              _onSearchChanged(value); // Update pencarian saat mengetik
            },
            onSubmitted: (value) {
              // Aksi saat tombol Enter ditekan
              if (searchResults.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ProductListPage(produkList: searchResults),
                  ),
                );
              }
            },
          ),
        ),
      ),
      body: searchResults.isEmpty
          ? const Center(child: Text('Tidak ada hasil pencarian'))
          : ListView.builder(
              itemCount: searchResults.length,
              itemBuilder: (context, index) {
                final produk = searchResults[index];
                return ListTile(
                  title: Text(produk.nama),
                  onTap: () {
                    // Navigasi ke halaman ProductListPage jika produk diklik
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductListPage(produkList: [produk]),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
