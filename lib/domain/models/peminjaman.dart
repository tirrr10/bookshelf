class Peminjaman {
  final String id;
  final String bukuId;
  final String judulBuku;
  final String peminjam;
  final String tanggalPinjam;
  final String tanggalKembali;
  final bool selesai;

  const Peminjaman({required this.id, required this.bukuId, required this.judulBuku,
    required this.peminjam, required this.tanggalPinjam,
    required this.tanggalKembali, required this.selesai});

  Peminjaman copyWith({bool? selesai}) => Peminjaman(
    id: id, bukuId: bukuId, judulBuku: judulBuku, peminjam: peminjam,
    tanggalPinjam: tanggalPinjam, tanggalKembali: tanggalKembali,
    selesai: selesai ?? this.selesai,
  );
}
