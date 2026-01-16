import 'package:flutter/material.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.fingerprint),
            title: const Text('Login dengan Sidik Jari'),
            onTap: () {
              Navigator.pushNamed(context, '/fingerprint');
            },
          ),
        ],
      ),
    );
  }
}
