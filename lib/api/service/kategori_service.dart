import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:toko_sandangan/api/model/kategori.dart';
import 'package:toko_sandangan/api/model/produk.dart';

class KategoriService {
  static const String url = "https://cd6513ec188a.ngrok-free.app/api/kategori";
  static Future<List<Kategori>> fetchKategori() async {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      if (result['response_status'] == 'OK') {
        return List<Kategori>.from(
          result['data'].map((item) => Kategori.fromJson(item)),
        );
      } else {
        throw Exception(result['response_message']);
      }
    } else {
      throw Exception('Failed to load categories');
    }
  }

  static Future<List<Produk>> fetchProdukByKategori(int kategoriId) async {
    final url = "http://127.0.0.1:8000/api/kategori/$kategoriId/produk";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      if (result['response_status'] == 'OK') {
        return List<Produk>.from(
          result['data'].map((item) => Produk.fromJson(item)),
        );
      } else {
        throw Exception(result['response_message']);
      }
    } else {
      throw Exception('Failed to load products');
    }
  }
}
