import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:toko_sandangan/api/model/produk.dart';

class ProdukService {
  static const String baseUrl =
      "https://cd6513ec188a.ngrok-free.app/api/produk";

  static Future<List<Produk>> fetchProduk() async {
    final response = await http.get(Uri.parse(baseUrl));
    try {
      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);

        if (result['response_status'] == 'OK') {
          List<Produk> produkList = List<Produk>.from(
            result['data'].map((produk) => Produk.fromJson(produk)),
          );
          return produkList;
        } else {
          throw Exception(result['response_message']);
        }
      } else {
        throw Exception(
            'Failed to fetch produk. Status code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<List<Produk>> fetchProdukByKategori(int kategoriId) async {
    final response = await http.get(
      Uri.parse(
          'https://cd6513ec188a.ngrok-free.app/api/kategori/$kategoriId/produk'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return (data['data'] as List).map((e) => Produk.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat produk berdasarkan kategori');
    }
  }
}
