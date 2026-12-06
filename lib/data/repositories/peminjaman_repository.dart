import 'package:flutter/foundation.dart';
import '../../domain/models/peminjaman.dart';
import '../services/bookshelf_service.dart';

class PeminjamanRepository extends ChangeNotifier {
  final BookShelfService _service;
  List<Peminjaman> _semua = [];
  PeminjamanRepository({required BookShelfService service}) : _service = service;
  Future<void> load() async { _semua = await _service.ambilPeminjaman(); notifyListeners(); }
  List<Peminjaman> get semua => List.unmodifiable(_semua);
  List<Peminjaman> get aktif => _semua.where((p) => !p.selesai).toList();
  List<Peminjaman> get selesai => _semua.where((p) => p.selesai).toList();
  int get jumlahAktif => aktif.length;
  void tambah({required BukuPinjam data}) {
    final nomor = _semua.length + 1;
    _semua = [Peminjaman(id: 'P${nomor.toString().padLeft(2, '0')}', bukuId: data.bukuId,
      judulBuku: data.judul, peminjam: 'Pengguna BookShelf', tanggalPinjam: '06 Des 2026',
      tanggalKembali: '13 Des 2026', selesai: false), ..._semua];
    notifyListeners();
  }
  void kembalikan(String id) {
    _semua = _semua.map((p) => p.id == id ? p.copyWith(selesai: true) : p).toList();
    notifyListeners();
  }
}

class BukuPinjam {
  final String bukuId;
  final String judul;
  const BukuPinjam({required this.bukuId, required this.judul});
}
