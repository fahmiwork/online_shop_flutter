import 'package:toko_sandangan/api/model/produk.dart';

class CartItem {
  final Produk produk;
  int quantity;

  CartItem({required this.produk, this.quantity = 1});
}
