import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toko_sandangan/pages/home/homepage.dart';
import 'package:toko_sandangan/pages/notifikasi/notifikasipage.dart';
import 'package:toko_sandangan/pages/profil/profilpage.dart';
import 'package:toko_sandangan/pages/setting/settingpage.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  int myCurrentIndex = 0;
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool loginStatus = prefs.getBool('isLoggedIn') ?? false;

    setState(() {
      isLoggedIn = loginStatus;
    });

    if (!loginStatus) {
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
    }
  }

  List<Widget> get pages => const [
        Homepage(),
        NotifikasiPage(),
        SettingsPage(),
        Profilpage(),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(boxShadow: [
          BoxShadow(blurRadius: 10, color: Colors.black, offset: Offset(8, 5))
        ]),
        child: ClipRRect(
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            selectedFontSize: 12,
            backgroundColor: const Color(0xFFFFFFFF),
            selectedItemColor: Color.fromARGB(255, 36, 3, 90),
            unselectedItemColor: Colors.grey,
            currentIndex: myCurrentIndex,
            onTap: (index) {
              setState(() {
                myCurrentIndex = index;
              });
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(IconlyLight.home),
                label: "Home",
              ),
              BottomNavigationBarItem(
                  icon: Icon(IconlyLight.notification), label: "Notification"),
              BottomNavigationBarItem(
                  icon: Icon(IconlyLight.setting), label: "Setting"),
              BottomNavigationBarItem(
                  icon: Icon(IconlyLight.profile), label: "Profile"),
            ],
          ),
        ),
      ),
      body: pages[myCurrentIndex],
    );
  }
}
