import 'package:flutter/material.dart';
import 'package:toko_sandangan/api/model/produk.dart';
import '../api/model/cart_item.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addToCart(Produk produk) {
    final index = _items.indexWhere((item) => item.produk.nama == produk.nama);
    if (index >= 0) {
      _items[index].quantity += 1;
    } else {
      _items.add(CartItem(produk: produk));
    }
    notifyListeners();
  }

  void removeFromCart(Produk produk) {
    _items.removeWhere((item) => item.produk.nama == produk.nama);
    notifyListeners();
  }

  void updateQuantity(Produk produk, int quantity) {
    final index = _items.indexWhere((item) => item.produk.nama == produk.nama);
    if (index >= 0) {
      _items[index].quantity = quantity;
      notifyListeners();
    }
  }

  double getTotalHarga() {
    double total = 0;
    for (var item in _items) {
      total += item.produk.harga * item.quantity;
    }
    return total;
  }

  int get totalItems {
    return _items.length;
  }
}
