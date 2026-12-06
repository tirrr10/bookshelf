import '../../domain/models/tips_baca.dart';
import '../services/bookshelf_service.dart';

class TipsRepository {
  final BookShelfService _service;
  List<TipsBaca> _semua = [];
  TipsRepository({required BookShelfService service}) : _service = service;
  Future<void> load() async => _semua = await _service.ambilTips();
  List<TipsBaca> get semua => List.unmodifiable(_semua);
}
