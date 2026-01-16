import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:toko_sandangan/api/model/notifikasi.dart';
import 'package:toko_sandangan/api/service/notifikasi_service.dart';
import 'package:toko_sandangan/pages/notifikasi/components/padding.dart';

class NotifikasiPage extends StatefulWidget {
  const NotifikasiPage({super.key});

  @override
  State<NotifikasiPage> createState() => _NotifikasiPageState();
}

class _NotifikasiPageState extends State<NotifikasiPage> {
  List<NotifikasiModel> allNotifications = [];
  List<NotifikasiModel> filteredNotifications = [];
  bool _isSearching = false;
  // ignore: unused_field
  String _searchText = "";
  TextEditingController searchController = TextEditingController();

  /// Simpan daftar notifikasi yang sudah dibuka
  final Set<int> _openedNotif = {};

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    try {
      final result = await NotifikasiService.fetchNotifikasi();
      setState(() {
        allNotifications = result;
        filteredNotifications = result;
      });
    } catch (e) {
      // ignore: avoid_print
      print('Error fetch notifikasi: $e');
    }
  }

  void _filterNotifications(String text) {
    setState(() {
      if (text.isEmpty) {
        filteredNotifications = allNotifications;
      } else {
        filteredNotifications = allNotifications.where((notif) {
          return notif.title.toLowerCase().contains(text.toLowerCase()) ||
              notif.body.toLowerCase().contains(text.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: "Notifikasi",
        isSearching: _isSearching,
        controller: searchController,
        onChanged: (text) {
          _searchText = text;
          _filterNotifications(text);
        },
        onSearchTap: () => setState(() => _isSearching = true),
        onClearSearchText: () {
          setState(() {
            searchController.clear();
            _filterNotifications('');
          });
        },
        onExitSearch: () {
          setState(() {
            _isSearching = false;
            searchController.clear();
            _filterNotifications('');
          });
        },
      ),
      body: RefreshIndicator(
        onRefresh: fetchData,
        backgroundColor: Colors.greenAccent,
        color: Colors.white,
        child: filteredNotifications.isEmpty
            ? const Center(child: Text("Tidak ada notifikasi"))
            : ListView.builder(
                itemCount: filteredNotifications.length,
                itemBuilder: (context, index) {
                  final notif = filteredNotifications[index];
                  final isOpened = _openedNotif.contains(index);

                  return Container(
                    color: isOpened
                        ? Colors.white // sudah dibuka = putih
                        : Colors.greenAccent.withOpacity(0.2), // belum dibuka
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color.fromARGB(255, 36, 3, 90),
                        child:
                            Icon(IconlyLight.notification, color: Colors.white),
                      ),
                      title: Text(
                        notif.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(notif.body),
                      trailing: Text(
                        notif.time,
                        style:
                            const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      onTap: () {
                        setState(() {
                          _openedNotif
                              .add(index); // tandai sebagai sudah dibuka
                        });

                        if (notif.link.contains('produk')) {
                          Navigator.pushNamed(
                            context,
                            '/produkDetail',
                            arguments: {
                              'produkId': notif.produkId,
                              'id_categories': notif.id_categories,
                              'nama': notif.nama,
                              'deskripsi': notif.deskripsi,
                              'harga': notif.harga,
                              'gambar': notif.gambar,
                            },
                          );
                        } else if (notif.link.contains('kategori')) {
                          Navigator.pushNamed(
                            context,
                            '/kategoriProduk',
                            arguments: {
                              'kategoriId': notif.id_categories,
                              'kategoriName': notif.kategoriName,
                            },
                          );
                        }
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
