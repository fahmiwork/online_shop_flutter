// file: list_penilaian.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:http/http.dart' as http;

class ListPenilaianWidget extends StatefulWidget {
  final int produkId;

  const ListPenilaianWidget({super.key, required this.produkId});

  @override
  State<ListPenilaianWidget> createState() => ListPenilaianWidgetState();
}

class ListPenilaianWidgetState extends State<ListPenilaianWidget> {
  late Future<List<dynamic>> _penilaianFuture;
  final ScrollController _scrollController = ScrollController();

  Future<List<dynamic>> _fetchPenilaian() async {
    final url = Uri.parse(
        'https://cd6513ec188a.ngrok-free.app/api/penilaian/${widget.produkId}');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['data'];
    } else {
      throw Exception('Gagal memuat penilaian');
    }
  }

  void refreshPenilaian() {
    setState(() {
      _penilaianFuture = _fetchPenilaian();
    });
  }

  @override
  void initState() {
    super.initState();
    // Future hanya dipanggil sekali saat init
    _penilaianFuture = _fetchPenilaian();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: _penilaianFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return const Text('Gagal memuat penilaian');
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Text('Belum ada komentar.');
        }

        final penilaianList = snapshot.data!;

        return ListView.builder(
          controller: _scrollController, // simpan posisi scroll
          shrinkWrap: true,
          physics: const ClampingScrollPhysics(), // biar smooth
          itemCount: penilaianList.length,
          itemBuilder: (context, index) {
            final penilaian = penilaianList[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(penilaian['nama_user'] ?? ''),
                    RatingBarIndicator(
                      rating: (penilaian['rating'] ?? 0).toDouble(),
                      itemBuilder: (context, _) =>
                          const Icon(Icons.star, color: Colors.amber),
                      itemCount: 5,
                      itemSize: 18,
                    ),
                  ],
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(penilaian['komentar'] ?? ''),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
