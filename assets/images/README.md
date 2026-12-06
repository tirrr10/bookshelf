# Cover buku BookShelf

Saat ini cover ditampilkan memakai `Image.network` dengan URL gambar yang dicatat pada `coverUrl` di `lib/data/services/bookshelf_service.dart`.

Folder ini disediakan jika nanti ingin mengganti cover online menjadi file lokal (misalnya `laskar_pelangi.jpg`). Jika menggunakan file lokal, tambahkan folder ini pada bagian `flutter: assets:` di `pubspec.yaml`, lalu ubah widget `BookCover` menjadi `Image.asset`.

Aplikasi memerlukan koneksi internet untuk memuat cover online. Jika URL tidak tersedia atau perangkat offline, widget otomatis menampilkan placeholder.
