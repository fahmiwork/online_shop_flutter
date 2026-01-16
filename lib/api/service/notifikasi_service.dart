import 'package:http/http.dart' as http;
import 'package:toko_sandangan/api/model/notifikasi.dart';
import 'dart:convert';

class NotifikasiService {
  static Future<List<NotifikasiModel>> fetchNotifikasi() async {
    final response = await http.get(
      Uri.parse('https://cd6513ec188a.ngrok-free.app/api/notifikasi'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => NotifikasiModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal memuat notifikasi');
    }
  }
}
