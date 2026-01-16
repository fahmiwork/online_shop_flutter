import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:toko_sandangan/api/model/produk.dart';
import 'package:toko_sandangan/pages/home/userdetailpage.dart';
import 'package:toko_sandangan/providers/cart_provider.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ProdukCard extends StatelessWidget {
  final Produk produk;
  const ProdukCard({super.key, required this.produk});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    final cartProvider = Provider.of<CartProvider>(context, listen: false);

    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UserDetailPage(
                produkId: produk.id, // <-- tambahkan ini
                nama: produk.nama,
                id_categories: produk.idCategories,
                deskripsi: produk.deskripsi,
                harga: produk.harga,
                gambar: produk.gambar,
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Produk
            SizedBox(
              height: 120,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(10)),
                child: Image.network(
                  'https://c5124e8c4b6d.ngrok-free.app/img/${produk.gambar}',
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(
                      Icons.image_not_supported,
                      size: 40,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ),

            // Konten Produk
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      produk.nama,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // ⭐ Rata-rata Rating
                    if (produk.rataRating != null)
                      RatingBarIndicator(
                        rating: produk.rataRating!,
                        itemBuilder: (context, _) => const Icon(
                          Icons.star,
                          color: Colors.amber,
                        ),
                        itemCount: 5,
                        itemSize: 16,
                        direction: Axis.horizontal,
                      ),

                    // Harga dan tombol keranjang
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          currencyFormat.format(produk.harga),
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                        SizedBox(
                          width: 40,
                          height: 40,
                          child: Card(
                            elevation: 2,
                            shape: const CircleBorder(),
                            color: Colors.amberAccent,
                            child: IconButton(
                              icon: const Icon(Icons.add_shopping_cart,
                                  color: Colors.black, size: 18),
                              onPressed: () {
                                cartProvider.addToCart(produk);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Ditambahkan ke keranjang'),
                                    duration: Duration(seconds: 1),
                                  ),
                                );
                              },
                              tooltip: 'Tambah ke keranjang',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
