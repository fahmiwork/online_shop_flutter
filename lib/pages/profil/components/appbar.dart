import 'package:flutter/material.dart';

class ProfilAppbar extends StatelessWidget {
  const ProfilAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Colors.orange, Colors.red])),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Profil"),
      ),
    );
  }
}
