import 'package:flutter/foundation.dart';
import '../../data/repositories/peminjaman_repository.dart';
import '../../domain/models/peminjaman.dart';

class PeminjamanViewModel extends ChangeNotifier {
  final PeminjamanRepository _repository;
  bool isLoading = false;
  String error = '';
  String _filter = 'Semua';
  PeminjamanViewModel({required PeminjamanRepository repository}) : _repository = repository;
  String get filter => _filter;
  void pilihFilter(String nilai) { _filter = nilai; notifyListeners(); }
  List<Peminjaman> get daftar => _filter == 'Aktif' ? _repository.aktif : _filter == 'Selesai' ? _repository.selesai : _repository.semua;
  void kembalikan(String id) { _repository.kembalikan(id); notifyListeners(); }
  Future<void> load() async { isLoading = true; error = ''; notifyListeners(); try { await _repository.load(); } catch (e) { error = 'Gagal memuat data: $e'; } isLoading = false; notifyListeners(); }
}
