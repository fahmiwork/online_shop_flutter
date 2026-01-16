import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class InputPenilaianWidget extends StatefulWidget {
  final int produkId;
  final VoidCallback onSubmitted;

  const InputPenilaianWidget({
    super.key,
    required this.produkId,
    required this.onSubmitted,
  });

  @override
  State<InputPenilaianWidget> createState() => _InputPenilaianWidgetState();
}

class _InputPenilaianWidgetState extends State<InputPenilaianWidget> {
  double _rating = 0;
  final _namaController = TextEditingController();
  final _komentarController = TextEditingController();
  bool _isSubmitting = false;
  bool _hasSubmitted = false;

  @override
  void initState() {
    super.initState();
    _checkIfSubmitted();
    loadUserData();
  }

  Future<void> _checkIfSubmitted() async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'penilaian_${widget.produkId}';
    final submitted = prefs.getBool(key) ?? false;

    setState(() {
      _hasSubmitted = submitted;
    });
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final savedName = prefs.getString('user_name') ?? 'Nama Tidak Diketahui';
    setState(() {
      _namaController.text = savedName;
    });
  }

  Future<void> _submitPenilaian() async {
    final nama = _namaController.text.trim();
    final komentar = _komentarController.text.trim();

    if (nama.isEmpty || komentar.isEmpty || _rating == 0) return;

    setState(() => _isSubmitting = true);

    final url = Uri.parse('https://cd6513ec188a.ngrok-free.app/api/penilaian');
    final response = await http.post(url, body: {
      'produk_id': widget.produkId.toString(),
      'nama_user': nama,
      'komentar': komentar,
      'rating': _rating.toInt().toString(),
    });

    setState(() => _isSubmitting = false);

    if (response.statusCode == 200) {
      final prefs = await SharedPreferences.getInstance();
      final key = 'penilaian_${widget.produkId}';
      await prefs.setBool(key, true);

      setState(() {
        _hasSubmitted = true;
        _rating = 0;
      });

      _komentarController.clear();
      widget.onSubmitted();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_hasSubmitted) {
      return const Text(
        "Anda sudah memberikan penilaian.",
        style: TextStyle(fontStyle: FontStyle.italic),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Beri Penilaian",
            style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        RatingBar.builder(
          initialRating: _rating,
          minRating: 1,
          allowHalfRating: false,
          itemCount: 5,
          itemBuilder: (context, _) =>
              const Icon(Icons.star, color: Colors.amber),
          onRatingUpdate: (rating) => setState(() => _rating = rating),
        ),
        const SizedBox(height: 12),

        // Nama User - tidak bisa diedit
        TextField(
          controller: _namaController,
          readOnly: true,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Nama Anda',
          ),
        ),
        const SizedBox(height: 12),

        // Komentar
        TextField(
          controller: _komentarController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Komentar',
          ),
        ),
        const SizedBox(height: 12),

        // Tombol Kirim
        Container(
          alignment: Alignment.center,
          child: ElevatedButton(
            style: const ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.amber),
              elevation: WidgetStatePropertyAll(3),
              fixedSize: WidgetStatePropertyAll(Size(200, 50)),
              alignment: Alignment.center,
            ),
            onPressed: _isSubmitting ? null : _submitPenilaian,
            child: Text(_isSubmitting ? 'Mengirim...' : 'Kirim'),
          ),
        ),
      ],
    );
  }
}
