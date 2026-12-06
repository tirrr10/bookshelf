import '../../domain/models/buku.dart';
import '../../domain/models/peminjaman.dart';
import '../../domain/models/tips_baca.dart';

/// Sumber data simulasi. Data disimpan sementara di memori.
/// Cover buku dimuat dari URL gambar saat perangkat terhubung ke internet.
class BookShelfService {
  Future<List<Buku>> ambilBuku() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      Buku(
        id: 'B01', judul: 'Laskar Pelangi', penulis: 'Andrea Hirata',
        kategori: 'Novel',
        deskripsi: 'Kisah perjuangan sekelompok anak di Belitung dalam meraih pendidikan dan cita-cita.',
        tahun: 2005, stok: 4, warna: 'blue',
        coverUrl: 'https://image.idntimes.com/post/20220922/laspel-0bd915a277fa7c7dda0d28f8de53b307.jpg',
      ),
      Buku(
        id: 'B02', judul: 'Bumi', penulis: 'Tere Liye', kategori: 'Fantasi',
        deskripsi: 'Petualangan Raib, Seli, dan Ali menjelajahi dunia paralel yang penuh misteri.',
        tahun: 2014, stok: 3, warna: 'green',
        coverUrl: 'https://cdn.idntimes.com/content-images/community/2019/03/cover-buku-novel-terbaru-bumi-tere-liye-harga-murah-e1d8cec973aea1b27cbb6eef48ad8631.jpg',
      ),
      Buku(
        id: 'B03', judul: 'Atomic Habits', penulis: 'James Clear',
        kategori: 'Pengembangan Diri',
        deskripsi: 'Panduan membangun kebiasaan baik melalui perubahan kecil yang konsisten.',
        tahun: 2018, stok: 5, warna: 'orange',
        coverUrl: 'https://cdn.media.amplience.net/s/mardel/3967338-3967338-IMGSET',
      ),
      Buku(
        id: 'B04', judul: 'Filosofi Teras', penulis: 'Henry Manampiring',
        kategori: 'Filsafat',
        deskripsi: 'Pengenalan filsafat Stoisisme untuk menjalani hidup dengan lebih tenang.',
        tahun: 2018, stok: 2, warna: 'teal',
        coverUrl: 'https://down-id.img.susercontent.com/file/id-11134207-7rbk4-m6fw7usf2tyi89',
      ),
      Buku(
        id: 'B05', judul: 'Negeri 5 Menara', penulis: 'Ahmad Fuadi',
        kategori: 'Novel',
        deskripsi: 'Perjalanan enam santri yang belajar tentang mimpi, persahabatan, dan kerja keras.',
        tahun: 2009, stok: 0, warna: 'purple',
        coverUrl: 'https://www.static-src.com/wcsstore/Indraprastha/images/catalog/full/81/MTA-1912013/gramedia-pustaka-utama_negeri-5-menara_full02.jpg',
      ),
      Buku(
        id: 'B06', judul: 'The Psychology of Money', penulis: 'Morgan Housel',
        kategori: 'Keuangan',
        deskripsi: 'Cerita dan pelajaran tentang hubungan perilaku manusia dengan uang.',
        tahun: 2020, stok: 2, warna: 'pink',
        coverUrl: 'https://cdn1.productnation.co/stg/sites/6/63340f11db266.jpeg',
      ),
    ];
  }

  Future<List<Peminjaman>> ambilPeminjaman() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      Peminjaman(id: 'P01', bukuId: 'B01', judulBuku: 'Laskar Pelangi', peminjam: 'Fathir', tanggalPinjam: '02 Des 2026', tanggalKembali: '09 Des 2026', selesai: false),
      Peminjaman(id: 'P02', bukuId: 'B03', judulBuku: 'Atomic Habits', peminjam: 'Nadia', tanggalPinjam: '25 Nov 2026', tanggalKembali: '02 Des 2026', selesai: true),
      Peminjaman(id: 'P03', bukuId: 'B04', judulBuku: 'Filosofi Teras', peminjam: 'Rizky', tanggalPinjam: '04 Des 2026', tanggalKembali: '11 Des 2026', selesai: false),
    ];
  }

  Future<List<TipsBaca>> ambilTips() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return const [
      TipsBaca(id: 'T01', judul: 'Mulai dari 10 Menit', ringkasan: 'Bangun kebiasaan membaca dari durasi yang ringan.', isi: 'Pilih waktu khusus setiap hari dan mulai membaca selama sepuluh menit. Setelah terasa nyaman, tingkatkan durasinya secara bertahap.', kategori: 'Kebiasaan', estimasiMenit: '2'),
      TipsBaca(id: 'T02', judul: 'Pilih Buku yang Disukai', ringkasan: 'Topik yang menarik membuat membaca terasa menyenangkan.', isi: 'Tidak perlu langsung memilih buku yang tebal atau berat. Mulailah dari tema yang benar-benar membuat kamu penasaran.', kategori: 'Panduan', estimasiMenit: '3'),
      TipsBaca(id: 'T03', judul: 'Buat Catatan Kecil', ringkasan: 'Catat ide dan kutipan yang menurutmu penting.', isi: 'Setelah satu sesi membaca, tuliskan satu sampai tiga hal yang kamu pelajari. Catatan singkat membantu mengingat isi buku.', kategori: 'Produktivitas', estimasiMenit: '2'),
    ];
  }
}
