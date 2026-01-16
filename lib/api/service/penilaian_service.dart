import 'dart:convert';
import 'package:http/http.dart' as http;

class PenilaianService {
  static Future<bool> kirimPenilaian({
    required int produkId,
    required int rating,
    required String komentar,
    required String namaUser,
  }) async {
    final response = await http.post(
      Uri.parse('https://cd6513ec188a.ngrok-free.app/api/penilaian'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'produk_id': produkId, // <-- harus dikirim!
        'rating': rating, // int 1-5
        'komentar': komentar, // string
        'nama_user': namaUser, // string
      }),
    );

    return response.statusCode == 200;
  }
}
