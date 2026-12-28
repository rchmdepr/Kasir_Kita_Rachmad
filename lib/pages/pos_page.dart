import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/product_model.dart';
import 'scanner_page.dart';

class POSPage extends StatefulWidget {
  const POSPage({super.key});

  @override
  State<POSPage> createState() => _POSPageState();
}

class _POSPageState extends State<POSPage> {
  final List<CartItem> cart = [];
  final NumberFormat currency = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  double get totalTransaction =>
      cart.fold(0, (total, item) => total + item.subtotal);

  Future<void> _openScanner() async {
    final code = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(builder: (context) => const ScannerPage()),
    );
    if (code != null && mounted) _processCode(code);
  }

  void _processCode(String code) {
    Product? product;
    for (final candidate in storeProducts) {
      if (candidate.code == code) {
        product = candidate;
        break;
      }
    }

    if (product == null) {
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Produk Tidak Dikenal'),
          content: Text("Kode barang '$code' tidak ada di database."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    final scannedProduct = product;
    setState(() {
      final existingIndex = cart.indexWhere(
        (item) => item.product.code == scannedProduct.code,
      );
      if (existingIndex == -1) {
        cart.add(CartItem(product: scannedProduct));
      } else {
        cart[existingIndex].quantity++;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Berhasil menambah: ${scannedProduct.name}')),
    );
  }

  Future<void> _checkout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Pembayaran'),
        content: Text(
          'Total belanja ${currency.format(totalTransaction)}. '
          'Proses pembayaran?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Tidak'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Ya'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    setState(cart.clear);
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Transaksi Berhasil!')));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('KasirKita'),
        actions: [
          IconButton(
            tooltip: 'Kosongkan keranjang',
            icon: const Icon(Icons.delete_outline),
            onPressed: cart.isEmpty ? null : () => setState(cart.clear),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: colors.primary,
            child: Column(
              children: [
                Text(
                  'Total Transaksi',
                  style: TextStyle(color: colors.onPrimary),
                ),
                Text(
                  currency.format(totalTransaction),
                  style: TextStyle(
                    color: colors.onPrimary,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: cart.isEmpty
                ? const Center(child: Text('Keranjang kosong. Scan produk!'))
                : ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final item = cart[index];
                      return Dismissible(
                        key: ValueKey(item.product.code),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          color: colors.error,
                          child: Icon(Icons.delete, color: colors.onError),
                        ),
                        onDismissed: (_) {
                          setState(() => cart.removeAt(index));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${item.product.name} dihapus dari keranjang',
                              ),
                            ),
                          );
                        },
                        child: ListTile(
                          leading: const Icon(Icons.shopping_bag),
                          title: Text('${item.quantity}x ${item.product.name}'),
                          subtitle: Text(item.product.code),
                          trailing: Text(currency.format(item.subtotal)),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openScanner,
        icon: const Icon(Icons.qr_code_scanner),
        label: const Text('Scan Produk'),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: FilledButton.icon(
          onPressed: cart.isEmpty ? null : _checkout,
          icon: const Icon(Icons.payment),
          label: const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Text('Bayar Sekarang'),
          ),
        ),
      ),
    );
  }
}
