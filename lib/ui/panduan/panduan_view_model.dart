import 'package:flutter/foundation.dart';

import '../../data/repositories/tips_repository.dart';
import '../../domain/models/tips_baca.dart';

class PanduanViewModel extends ChangeNotifier {
  final TipsRepository _repository;

  bool isLoading = false;
  String error = '';

  String _kataKunci = '';

  final Set<String> _tersimpan = {};

  PanduanViewModel({
    required TipsRepository repository,
  }) : _repository = repository;

  String get kataKunci => _kataKunci;

  void setKataKunci(String nilai) {
    _kataKunci = nilai;
    notifyListeners();
  }

  bool apakahTersimpan(String id) {
    return _tersimpan.contains(id);
  }

  void toggleSimpan(String id) {
    if (_tersimpan.contains(id)) {
      _tersimpan.remove(id);
    } else {
      _tersimpan.add(id);
    }

    notifyListeners();
  }

  List<TipsBaca> get tersaring {
    return _repository.semua.where((tips) {
      final judul = tips.judul.toLowerCase();
      final ringkasan = tips.ringkasan.toLowerCase();
      final kataKunci = _kataKunci.toLowerCase();

      return judul.contains(kataKunci) || ringkasan.contains(kataKunci);
    }).toList();
  }

  Future<void> load() async {
    isLoading = true;
    error = '';
    notifyListeners();

    try {
      await _repository.load();
    } catch (e) {
      error = 'Gagal memuat data: $e';
    }

    isLoading = false;
    notifyListeners();
  }
}
