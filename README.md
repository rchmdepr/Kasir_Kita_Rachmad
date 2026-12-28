# KasirKita

Aplikasi kasir Flutter untuk praktikum Interaksi QR Code. Kode QR berisi ID
produk, yang dicari pada data produk lokal saat dipindai.

## Fitur

- Katalog produk dengan QR untuk ditampilkan di perangkat kedua.
- Pemindaian QR dengan kamera; pemindai juga menyediakan tombol senter.
- Keranjang menggabungkan produk yang sama sebagai Qty dan menghitung subtotal
  serta total dalam format Rupiah.
- Produk tidak dikenal menampilkan dialog pemberitahuan.
- Item keranjang dapat dihapus dengan menggeser ke kiri.
- Pembayaran menampilkan konfirmasi; jika disetujui, keranjang dikosongkan.

## Menjalankan

Pastikan Flutter SDK tersedia (`flutter doctor`), kemudian dari folder proyek:

```shell
flutter pub get
flutter run
```

Jalankan di perangkat Android/iOS yang memiliki kamera. Buka **Lihat Katalog**
di perangkat lain untuk menampilkan QR, lalu pada perangkat kasir pilih
**Masuk ke Mesin Kasir** → **Scan Produk**. Contoh kode produk: `BRG-001`
hingga `BRG-004`.

Untuk memeriksa proyek:

```shell
flutter analyze
flutter test
```
