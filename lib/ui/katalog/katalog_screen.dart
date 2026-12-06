import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repositories/buku_repository.dart';
import '../../data/repositories/peminjaman_repository.dart';
import '../../domain/models/buku.dart';
import '../core/book_card.dart';
import '../core/book_cover.dart';
import '../core/state_views.dart';
import 'katalog_view_model.dart';

class KatalogScreen extends StatelessWidget {
  const KatalogScreen({super.key});
  @override Widget build(BuildContext context) => ChangeNotifierProvider(create: (_) => KatalogViewModel(repository: context.read<BukuRepository>())..load(), child: const _KatalogContent());
}
class _KatalogContent extends StatelessWidget {
  const _KatalogContent();
  @override Widget build(BuildContext context) => Consumer<KatalogViewModel>(builder: (context, vm, _) {
    if (vm.isLoading) return const LoadingView();
    if (vm.error.isNotEmpty) return ErrorView(message: vm.error, onRetry: vm.load);
    return SafeArea(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Padding(padding: const EdgeInsets.fromLTRB(20, 20, 20, 8), child: Text('Katalog Buku', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))), Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 12), child: TextField(onChanged: vm.setKataKunci, decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Cari judul atau penulis...'))), SizedBox(height: 48, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: vm.daftarKategori.map((k) => Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: ChoiceChip(label: Text(k), selected: vm.kategori == k, onSelected: (_) => vm.pilihKategori(k)))).toList())), Expanded(child: vm.bukuTersaring.isEmpty ? const EmptyView(message: 'Buku tidak ditemukan.') : ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: vm.bukuTersaring.map((b) => Padding(padding: const EdgeInsets.only(bottom: 10), child: BookCard(buku: b, onTap: () => _detail(context, b)))).toList()))]));
  });
  void _detail(BuildContext context, Buku buku) {
    showModalBottomSheet<void>(context: context, isScrollControlled: true, builder: (sheetContext) => SafeArea(
      child: SingleChildScrollView(child: Padding(padding: const EdgeInsets.fromLTRB(22, 24, 22, 30), child: Column(
        mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: BookCover(imageUrl: buku.coverUrl, title: buku.judul, width: 132, height: 188)),
          const SizedBox(height: 18),
          Text(buku.judul, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6), Text('Oleh ${buku.penulis} • ${buku.tahun}'),
          const SizedBox(height: 14), Chip(label: Text(buku.kategori)),
          Text(buku.deskripsi), const SizedBox(height: 12),
          Text('Stok tersedia: ${buku.stok}'), const SizedBox(height: 16),
          SizedBox(width: double.infinity, child: FilledButton.icon(
            onPressed: buku.stok == 0 ? null : () {
              context.read<PeminjamanRepository>().tambah(data: BukuPinjam(bukuId: buku.id, judul: buku.judul));
              Navigator.pop(sheetContext);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Buku berhasil dipinjam!')));
            }, icon: const Icon(Icons.bookmark_add_outlined), label: const Text('Pinjam buku'))),
        ],
      ))),
    ));
  }
}
