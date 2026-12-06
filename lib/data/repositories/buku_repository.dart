import '../../domain/models/buku.dart';
import '../services/bookshelf_service.dart';

class BukuRepository {
  final BookShelfService _service;
  List<Buku> _semua = [];
  BukuRepository({required BookShelfService service}) : _service = service;
  Future<void> load() async => _semua = await _service.ambilBuku();
  List<Buku> get semua => List.unmodifiable(_semua);
  List<String> get kategori => ['Semua', ...{for (final b in _semua) b.kategori}];
}
