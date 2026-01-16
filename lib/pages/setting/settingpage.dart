import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDarkMode = false;
  bool _isNotificationEnabled = true;

  Future<void> _refreshNotifications() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [
            Colors.greenAccent,
            Color.fromARGB(255, 4, 31, 90)
          ])),
        ),
        title: const Text(
          'Pengaturan',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: RefreshIndicator(
        backgroundColor: Colors.greenAccent,
        color: Colors.white,
        onRefresh: _refreshNotifications,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Dark Mode Option
            SwitchListTile(
              title: const Text('Tema Gelap'),
              subtitle: const Text('Aktifkan atau matikan mode gelap'),
              value: _isDarkMode,
              onChanged: (bool value) {
                setState(() {
                  _isDarkMode = value;
                });
              },
              secondary: const Icon(Icons.nightlight_round),
            ),
            const Divider(),

            // Notification Option
            SwitchListTile(
              title: const Text('Notifikasi'),
              subtitle: const Text('Aktifkan atau matikan notifikasi'),
              value: _isNotificationEnabled,
              onChanged: (bool value) {
                setState(() {
                  _isNotificationEnabled = value;
                });
              },
              secondary: const Icon(Icons.notifications),
            ),
            const Divider(),

            // Account Settings Option
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Pengaturan Akun'),
              onTap: () {
                // Aksi saat pengaturan akun diklik
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AccountSettingsPage(),
                  ),
                );
              },
            ),
            const Divider(),

            // About App Option
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Tentang Aplikasi'),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Aplikasi Flutter Saya',
                  applicationVersion: '1.0.0',
                  applicationIcon: const Icon(Icons.flutter_dash),
                  children: [
                    const Text('Ini adalah aplikasi contoh Flutter.'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Akun (dummy)
class AccountSettingsPage extends StatelessWidget {
  const AccountSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan Akun'),
      ),
      body: const Center(
        child: Text('Halaman pengaturan akun masih dalam pengembangan'),
      ),
    );
  }
}
