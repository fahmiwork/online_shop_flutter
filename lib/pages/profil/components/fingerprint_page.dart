import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class FingerprintPage extends StatelessWidget {
  const FingerprintPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fingerprint Login')),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.fingerprint),
          label: const Text('Autentikasi dengan Sidik Jari'),
          onPressed: () async {
            final auth = LocalAuthentication();
            final bool canAuthenticate = await auth.canCheckBiometrics;
            if (canAuthenticate) {
              final didAuthenticate = await auth.authenticate(
                localizedReason: 'Gunakan sidik jari untuk login',
                options: const AuthenticationOptions(
                  biometricOnly: true,
                  stickyAuth: true,
                ),
              );

              if (didAuthenticate) {
                // Arahkan ke home jika berhasil
                if (context.mounted) {
                  Navigator.pushReplacementNamed(context, '/home');
                }
              }
            }
          },
        ),
      ),
    );
  }
}
