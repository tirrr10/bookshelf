import 'package:flutter/foundation.dart';
import '../../data/repositories/buku_repository.dart';
import '../../domain/models/buku.dart';

class KatalogViewModel extends ChangeNotifier {
  final BukuRepository _repository;
  bool isLoading = false;
  String error = '';
  String _kataKunci = '';
  String _kategori = 'Semua';
  KatalogViewModel({required BukuRepository repository}) : _repository = repository;
  String get kataKunci => _kataKunci;
  String get kategori => _kategori;
  List<String> get daftarKategori => _repository.kategori;
  void setKataKunci(String nilai) { _kataKunci = nilai; notifyListeners(); }
  void pilihKategori(String nilai) { _kategori = nilai; notifyListeners(); }
  List<Buku> get bukuTersaring => _repository.semua.where((b) {
    final cocokTeks = b.judul.toLowerCase().contains(_kataKunci.toLowerCase()) || b.penulis.toLowerCase().contains(_kataKunci.toLowerCase());
    return cocokTeks && (_kategori == 'Semua' || b.kategori == _kategori);
  }).toList();
  Future<void> load() async { isLoading = true; error = ''; notifyListeners(); try { await _repository.load(); } catch (e) { error = 'Gagal memuat data: $e'; } isLoading = false; notifyListeners(); }
}
