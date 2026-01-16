import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toko_sandangan/auth/login_page.dart';
import 'package:toko_sandangan/auth/registrasi_page.dart';
import 'package:toko_sandangan/bottom/bottomnavbar.dart';
import 'package:toko_sandangan/pages/get_started.dart';
import 'package:toko_sandangan/pages/home/components/products/produk_by_kategori.dart';
import 'package:toko_sandangan/pages/home/userdetailpage.dart';
import 'package:toko_sandangan/pages/profil/components/fingerprint_page.dart';
import 'package:toko_sandangan/pages/profil/components/setting_page.dart';
import 'package:toko_sandangan/pages/splash_screen.dart';
import 'package:toko_sandangan/providers/cart_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toko Sandangan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const SplashScreen(),
      routes: {
        '/getstarted': (context) => const GetStartedPage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegistrasiPage(),
        '/home': (context) => const Bottomnavbar(),
        '/setting': (context) => const SettingPage(),
        '/fingerprint': (context) => const FingerprintPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/produkDetail') {
          final args = settings.arguments as Map;
          return MaterialPageRoute(
            builder: (_) => UserDetailPage(
              produkId: args['produkId'],
              id_categories: args['id_categories'],
              nama: args['nama'],
              deskripsi: args['deskripsi'],
              harga: args['harga'],
              gambar: args['gambar'],
            ),
          );
        } else if (settings.name == '/kategoriProduk') {
          final args = settings.arguments as Map;
          return MaterialPageRoute(
            builder: (_) => ProdukByKategoriPage(
              kategoriId: args['kategoriId'],
              kategoriName: args['kategoriName'],
            ),
          );
        }
        return null;
      },
    );
  }
}
