import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import '../data/repositories/buku_repository.dart';
import '../data/repositories/peminjaman_repository.dart';
import '../data/repositories/tips_repository.dart';
import '../data/services/bookshelf_service.dart';

Widget buildDependencies({required Widget child}) {
  return MultiProvider(providers: [
    Provider<BookShelfService>(create: (_) => BookShelfService()),
    Provider<BukuRepository>(create: (context) => BukuRepository(service: context.read<BookShelfService>())),
    ChangeNotifierProvider<PeminjamanRepository>(create: (context) => PeminjamanRepository(service: context.read<BookShelfService>())),
    Provider<TipsRepository>(create: (context) => TipsRepository(service: context.read<BookShelfService>())),
  ], child: child);
}
