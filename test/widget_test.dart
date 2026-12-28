import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kasir_kita/main.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  testWidgets('menu kasir membuka halaman POS dengan pembayaran nonaktif', (
    tester,
  ) async {
    await tester.pumpWidget(const KasirKitaApp());

    await tester.tap(find.text('Masuk ke Mesin Kasir'));
    await tester.pumpAndSettle();

    expect(find.text('Keranjang kosong. Scan produk!'), findsOneWidget);
    expect(find.text('Rp 0'), findsOneWidget);
    final paymentButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Bayar Sekarang'),
    );
    expect(paymentButton.onPressed, isNull);
  });

  testWidgets('katalog menampilkan QR untuk setiap produk', (tester) async {
    await tester.pumpWidget(const KasirKitaApp());

    await tester.tap(find.text('Lihat Katalog (Sumber QR)'));
    await tester.pumpAndSettle();

    expect(find.byType(QrImageView), findsNWidgets(4));
    expect(find.text('BRG-001'), findsOneWidget);
  });
}
