# BookShelf

**BookShelf** adalah aplikasi mobile berbasis Flutter yang dirancang sebagai prototipe manajemen perpustakaan sederhana. Aplikasi ini membantu pengguna melihat koleksi buku, mencari buku berdasarkan judul atau penulis, melihat informasi buku, melakukan simulasi peminjaman dan pengembalian, serta membaca tips untuk membangun kebiasaan membaca.

Project ini menggunakan **tema Dark Mode dengan aksen biru** dan **data simulasi**. Struktur kode diadaptasi dari pola arsitektur project PPM Kebun Rumah, dengan pemisahan Model, Service, Repository, ViewModel, dan tampilan (Screen/UI).

## Tujuan Aplikasi

1. Menyediakan katalog buku digital sederhana.
2. Memudahkan pengguna menemukan buku melalui pencarian dan filter kategori.
3. Menampilkan informasi buku, seperti penulis, kategori, tahun terbit, deskripsi, dan stok.
4. Memperagakan proses peminjaman serta pengembalian buku.
5. Menyediakan panduan singkat untuk membangun kebiasaan membaca.
6. Menerapkan pemisahan tanggung jawab kode menggunakan pola Service–Repository–ViewModel–View.

## Fitur Aplikasi

### 1. Beranda

- Menampilkan salam dan pengenalan aplikasi BookShelf.
- Menampilkan ringkasan jumlah koleksi buku dan jumlah peminjaman yang masih aktif.
- Menampilkan beberapa rekomendasi buku.
- Menyediakan tombol untuk membuka katalog.
- Pengguna dapat membuka ringkasan detail buku dari daftar rekomendasi.

### 2. Katalog Buku

- Menampilkan daftar buku beserta gambar cover, judul, penulis, kategori, dan informasi stok.
- Pencarian buku berdasarkan judul atau nama penulis.
- Filter buku berdasarkan kategori.
- Menampilkan detail buku, termasuk deskripsi dan tahun terbit.
- Menyediakan tombol **Pinjam Buku**. Tombol tidak aktif apabila stok buku bernilai nol.

### 3. Peminjaman

- Menampilkan daftar transaksi peminjaman simulasi.
- Memisahkan transaksi berdasarkan status, yaitu semua, aktif, dan selesai.
- Menampilkan informasi buku dan tanggal peminjaman/pengembalian.
- Menyediakan aksi pengembalian untuk mengubah status transaksi menjadi selesai.

### 4. Panduan Membaca

- Menampilkan beberapa tips untuk membangun kebiasaan membaca.
- Menampilkan rekomendasi buku dengan gambar cover.
- Pencarian tips berdasarkan judul atau ringkasan.
- Membuka detail tips untuk membaca penjelasan lebih lanjut.
- Menyediakan tombol bookmark untuk menandai atau membatalkan penyimpanan tips selama aplikasi berjalan.

### 5. Gambar Cover Buku

- Cover buku ditampilkan menggunakan URL gambar online.
- Widget `BookCover` menyediakan indikator ketika gambar sedang dimuat.
- Jika gambar gagal dimuat atau URL kosong, aplikasi menampilkan placeholder agar tata letak tetap rapi.
- Karena gambar berasal dari internet, perangkat perlu memiliki koneksi internet agar cover dapat dimuat.

## Teknologi yang Digunakan

| Teknologi      | Kegunaan                                          |
| -------------- | ------------------------------------------------- |
| Flutter        | Framework untuk membangun antarmuka aplikasi      |
| Dart           | Bahasa pemrograman                                |
| Provider       | Dependency injection dan penyedia state ke widget |
| ChangeNotifier | Memberi tahu UI ketika state tertentu berubah     |
| Material 3     | Komponen dan gaya antarmuka                       |
| Image.network  | Memuat gambar cover buku dari URL                 |

## Arsitektur dan Alur Data

Project menggunakan pemisahan tanggung jawab dengan alur umum berikut:

```text
Screen / View
     |
     v
ViewModel
     |
     v
Repository
     |
     v
Service
     |
     v
Data Simulasi
```

Penjelasan setiap bagian:

- **Model (`domain/models`)**: mendefinisikan bentuk data yang digunakan aplikasi, yaitu `Buku`, `Peminjaman`, dan `TipsBaca`.
- **Service (`data/services`)**: menyediakan data simulasi buku, transaksi peminjaman, dan tips membaca. Service juga memberikan jeda singkat untuk mensimulasikan proses pemuatan data.
- **Repository (`data/repositories`)**: menjadi perantara antara ViewModel dan Service. Repository menyediakan data yang dibutuhkan fitur terkait.
- **ViewModel (`ui/*/*_view_model.dart`)**: mengelola state dan logika tampilan, seperti status loading, pesan error, pencarian, filter, bookmark, dan perubahan status peminjaman.
- **Screen/UI (`ui`)**: menampilkan data dan menyediakan interaksi kepada pengguna.
- **Dependencies (`config/dependencies.dart`)**: mendaftarkan Service dan Repository menggunakan Provider agar dapat diakses oleh bagian aplikasi yang membutuhkannya.

Navigasi utama menggunakan `NavigationBar` dengan empat menu. `IndexedStack` digunakan untuk menampilkan halaman sesuai tab yang dipilih.

## Struktur Folder

```text
bookshelf/
├── assets/
│   └── images/
├── lib/
│   ├── config/
│   │   └── dependencies.dart
│   ├── data/
│   │   ├── repositories/
│   │   │   ├── buku_repository.dart
│   │   │   ├── peminjaman_repository.dart
│   │   │   └── tips_repository.dart
│   │   └── services/
│   │       └── bookshelf_service.dart
│   ├── domain/
│   │   └── models/
│   │       ├── buku.dart
│   │       ├── peminjaman.dart
│   │       └── tips_baca.dart
│   ├── ui/
│   │   ├── core/
│   │   │   ├── book_card.dart
│   │   │   ├── book_cover.dart
│   │   │   └── state_views.dart
│   │   ├── home/
│   │   │   ├── home_screen.dart
│   │   │   └── home_view_model.dart
│   │   ├── katalog/
│   │   │   ├── katalog_screen.dart
│   │   │   └── katalog_view_model.dart
│   │   ├── panduan/
│   │   │   ├── panduan_screen.dart
│   │   │   └── panduan_view_model.dart
│   │   ├── peminjaman/
│   │   │   ├── peminjaman_screen.dart
│   │   │   └── peminjaman_view_model.dart
│   │   └── shell/
│   │       └── app_shell.dart
│   ├── app.dart
│   └── main.dart
├── android/
├── ios/
├── linux/
├── web/
├── windows/
├── pubspec.yaml
└── README.md
```

## Sumber dan Pengelolaan Data

Aplikasi ini masih berupa prototipe pembelajaran. Data buku, tips membaca, dan transaksi peminjaman disediakan secara lokal oleh `BookShelfService` sebagai data simulasi. Project ini **belum menggunakan database, backend, maupun API**.

Konsekuensinya:

- Perubahan peminjaman dan pengembalian hanya tersimpan selama aplikasi berjalan.
- Bookmark tips juga hanya disimpan sementara di memori.
- Data akan kembali ke data awal ketika aplikasi dimulai ulang.
- Gambar cover menggunakan URL online sehingga membutuhkan koneksi internet dan ketersediaan URL sumber gambar.

## Pengembangan Selanjutnya

Beberapa pengembangan yang dapat ditambahkan pada versi berikutnya:

- Menggunakan database lokal atau backend untuk menyimpan data secara permanen.
- Menambahkan autentikasi pengguna dan peran petugas perpustakaan.
- Menambahkan pengelolaan data buku (tambah, ubah, dan hapus).
- Menambahkan tanggal jatuh tempo dan validasi keterlambatan pengembalian.
- Menyimpan bookmark secara permanen.
- Menyimpan cover buku sebagai aset lokal agar dapat ditampilkan tanpa koneksi internet.
