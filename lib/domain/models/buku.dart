class Buku {
  final String id;
  final String judul;
  final String penulis;
  final String kategori;
  final String deskripsi;
  final int tahun;
  final int stok;
  final String warna;
  final String coverUrl;

  const Buku({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.kategori,
    required this.deskripsi,
    required this.tahun,
    required this.stok,
    required this.warna,
    required this.coverUrl,
  });
}
