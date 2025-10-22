import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_page.dart';
import 'qr_scanner_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _logout(BuildContext context) async {
    await AuthService.clearAuthData();
    if (context.mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VMS App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const QRScannerPage()),
            );
          },
          icon: const Icon(Icons.qr_code_scanner),
          label: const Text('Check In (Scan QR)'),
        ),
      ),
    );
  }
}
