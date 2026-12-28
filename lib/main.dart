import 'package:flutter/material.dart';

import 'pages/catalog_page.dart';
import 'pages/pos_page.dart';

void main() {
  runApp(const KasirKitaApp());
}

class KasirKitaApp extends StatelessWidget {
  const KasirKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KasirKita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087F5B)),
        useMaterial3: true,
      ),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KasirKita')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.point_of_sale, size: 72),
              const SizedBox(height: 12),
              Text(
                'Sistem Kasir',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 28),
              FilledButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const POSPage(),
                  ),
                ),
                icon: const Icon(Icons.shopping_cart_checkout),
                label: const Text('Masuk ke Mesin Kasir'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => const CatalogPage(),
                  ),
                ),
                icon: const Icon(Icons.qr_code),
                label: const Text('Lihat Katalog (Sumber QR)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
