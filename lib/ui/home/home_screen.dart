import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repositories/buku_repository.dart';
import '../../data/repositories/peminjaman_repository.dart';
import '../../domain/models/buku.dart';
import '../core/book_card.dart';
import '../core/book_cover.dart';
import '../core/state_views.dart';
import 'home_view_model.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onBukaKatalog;
  const HomeScreen({super.key, required this.onBukaKatalog});
  @override Widget build(BuildContext context) => ChangeNotifierProvider(create: (_) => HomeViewModel(bukuRepository: context.read<BukuRepository>(), peminjamanRepository: context.read<PeminjamanRepository>())..load(), child: _HomeContent(onBukaKatalog: onBukaKatalog));
}
class _HomeContent extends StatelessWidget {
  final VoidCallback onBukaKatalog;
  const _HomeContent({required this.onBukaKatalog});
  @override Widget build(BuildContext context) => Consumer<HomeViewModel>(builder: (context, vm, _) {
    if (vm.isLoading) return const LoadingView();
    if (vm.error.isNotEmpty) return ErrorView(message: vm.error, onRetry: vm.load);
    final buku = context.read<BukuRepository>().semua;
    return SafeArea(child: ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 28), children: [
      Row(children: [Container(width: 44, height: 44, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.auto_stories_rounded)), const SizedBox(width: 12), const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('BOOKSHELF', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)), Text('Ruang kecil untuk banyak cerita')])) , const CircleAvatar(child: Icon(Icons.person_outline))]),
      const SizedBox(height: 26),
      Text('Halo, pembaca! 👋', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 6), Text('Temukan cerita dan pengetahuan baru hari ini.', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
      const SizedBox(height: 22),
      Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary, const Color(0xFF315B9B)]), borderRadius: BorderRadius.circular(22)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('READ. LEARN. REPEAT.', style: TextStyle(letterSpacing: 1.5, fontSize: 11, fontWeight: FontWeight.bold)), const SizedBox(height: 10), const Text('Satu buku bisa membuka\nbanyak kemungkinan.', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 14), Align(alignment: Alignment.centerRight, child: FilledButton.tonal(onPressed: onBukaKatalog, child: const Text('Jelajahi buku')))])),
      const SizedBox(height: 22),
      Row(children: [Expanded(child: _StatCard(icon: Icons.library_books, label: 'Koleksi buku', value: '${vm.jumlahBuku}')), const SizedBox(width: 12), Expanded(child: _StatCard(icon: Icons.bookmark_added_outlined, label: 'Dipinjam', value: '${vm.jumlahPeminjaman}'))]),
      const SizedBox(height: 26),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Rekomendasi buku', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)), TextButton(onPressed: onBukaKatalog, child: const Text('Lihat semua'))]),
      if (buku.isEmpty) const EmptyView(message: 'Belum ada buku tersedia.'),
      ...buku.take(3).map((b) => Padding(padding: const EdgeInsets.only(bottom: 10), child: BookCard(buku: b, onTap: () => _detailBuku(context, b)))),
    ]));
  });
  void _detailBuku(BuildContext context, Buku buku) {
    showDialog(context: context, builder: (dialogContext) => AlertDialog(
      title: Text(buku.judul),
      content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        BookCover(imageUrl: buku.coverUrl, title: buku.judul, width: 112, height: 158),
        const SizedBox(height: 14),
        Text('${buku.penulis}\n${buku.kategori} • ${buku.tahun}\n\n${buku.deskripsi}\n\nStok tersedia: ${buku.stok}'),
      ])),
      actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Tutup'))],
    ));
  }
}
class _StatCard extends StatelessWidget {
  final IconData icon; final String label; final String value;
  const _StatCard({required this.icon, required this.label, required this.value});
  @override Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: Theme.of(context).colorScheme.primary), const SizedBox(height: 12), Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)), Text(label, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant))])));
}
