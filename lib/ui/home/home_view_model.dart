import 'package:flutter/foundation.dart';
import '../../data/repositories/buku_repository.dart';
import '../../data/repositories/peminjaman_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final BukuRepository bukuRepository;
  final PeminjamanRepository peminjamanRepository;
  bool isLoading = false;
  String error = '';
  HomeViewModel({required this.bukuRepository, required this.peminjamanRepository});
  int get jumlahBuku => bukuRepository.semua.length;
  int get jumlahPeminjaman => peminjamanRepository.jumlahAktif;
  Future<void> load() async {
    isLoading = true; error = ''; notifyListeners();
    try { await Future.wait([bukuRepository.load(), peminjamanRepository.load()]); }
    catch (e) { error = 'Gagal memuat data: $e'; }
    isLoading = false; notifyListeners();
  }
}
