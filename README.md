# UTS Pemrograman Mobile 2 - Aplikasi Kasir Warung Makan

## Deskripsi Proyek

Aplikasi kasir untuk warung makan yang dibangun menggunakan Flutter dengan state management Cubit. Aplikasi ini mendukung perhitungan diskon per item dan diskon total transaksi, serta menggunakan widget Stack untuk menampilkan kategori menu.

## Struktur Proyek

```
lib/
+ blocs/
  + order_cubit.dart
+ models/
  + menu_model.dart
+ pages/
  + order_home_page.dart
  + order_summary_page.dart
  + category_stack_page.dart
+ widgets/
  + menu_card.dart
+ main.dart
```

## Bagian A – Teori

### 1. Jelaskan bagaimana state management dengan Cubit dapat membantu dalam pengelolaan transaksi yang memiliki logika diskon dinamis.

Cubit memungkinkan pengelolaan state secara reaktif dan terpusat. Dalam aplikasi kasir, ketika ada perubahan pada pesanan (tambah/kurang item), Cubit akan menghitung ulang subtotal, diskon per item, dan diskon global secara otomatis. Setiap perubahan state akan memicu rebuild UI yang relevan, memastikan tampilan total transaksi selalu up-to-date tanpa perlu manual update.

### 2. Apa perbedaan antara diskon per item dan diskon total transaksi? Berikan contoh penerapannya dalam aplikasi kasir.

- **Diskon per item**: Diskon yang diterapkan pada harga satuan item tertentu. Contoh: Kopi Hitam harga Rp 8.000 dengan diskon 10% menjadi Rp 7.200 per unit.
- **Diskon total transaksi**: Diskon yang diterapkan pada total keseluruhan pesanan setelah diskon per item. Contoh: Jika total belanja > Rp 100.000, dapat diskon 10% dari total tersebut.

### 3. Jelaskan manfaat penggunaan widget Stack pada tampilan kategori menu di aplikasi Flutter.

Widget Stack memungkinkan penempatan widget secara absolut (overlapping), yang berguna untuk membuat UI yang dinamis seperti kategori yang dapat dipilih dengan efek visual yang menarik. Dalam aplikasi ini, kategori ditampilkan sebagai Chip yang diposisikan horizontal menggunakan Positioned, memberikan pengalaman UI yang lebih interaktif dan responsif.

## Bagian B – Implementasi

### MenuModel
Class model untuk menu dengan properti id (String), name, price (int), category, discount (double 0-1), dan method getDiscountedPrice().

### OrderCubit
Cubit untuk mengelola state pesanan dengan method:
- addToOrder(MenuModel menu)
- removeFromOrder(MenuModel menu)
- updateQuantity(MenuModel menu, int qty)
- getTotal() - menghitung total setelah diskon
- clearOrder()

### MenuCard Widget
Widget untuk menampilkan menu dengan nama, harga asli, harga setelah diskon, dan tombol add/remove yang terhubung ke Cubit.

### CategoryStackPage
Halaman yang menggunakan Stack untuk menampilkan kategori sebagai Chip yang dapat dipilih, memfilter menu berdasarkan kategori.

### OrderHomePage
Halaman utama yang menggabungkan CategoryStackPage dan list MenuCard, dengan navigasi ke OrderSummaryPage.

### OrderSummaryPage
Halaman ringkasan pesanan yang menampilkan detail item, subtotal, diskon item, diskon global, dan total akhir.

## Bagian C – Bonus

Fitur diskon total transaksi 10% jika subtotal > Rp 100.000 telah diimplementasikan di OrderCubit dan ditampilkan di OrderSummaryPage.

## Cara Menjalankan

1. Pastikan Flutter SDK terinstall.
2. Jalankan `flutter pub get` untuk install dependencies.
3. Jalankan `flutter run` untuk menjalankan aplikasi.

## Dependencies

- flutter_bloc: Untuk state management dengan Cubit.
