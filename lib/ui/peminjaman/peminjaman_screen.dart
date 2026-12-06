import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repositories/buku_repository.dart';
import '../../data/repositories/peminjaman_repository.dart';
import '../../domain/models/buku.dart';
import '../../domain/models/peminjaman.dart';
import '../core/book_cover.dart';
import '../core/state_views.dart';
import 'peminjaman_view_model.dart';

class PeminjamanScreen extends StatelessWidget {
  const PeminjamanScreen({super.key});
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (_) => PeminjamanViewModel(repository: context.read<PeminjamanRepository>())..load(),
        child: const _PeminjamanContent(),
      );
}

class _PeminjamanContent extends StatelessWidget {
  const _PeminjamanContent();

  @override
  Widget build(BuildContext context) => Consumer<PeminjamanViewModel>(builder: (context, vm, _) {
        if (vm.isLoading) return const LoadingView();
        if (vm.error.isNotEmpty) return ErrorView(message: vm.error, onRetry: vm.load);
        final buku = context.watch<BukuRepository>().semua;
        return SafeArea(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(padding: const EdgeInsets.fromLTRB(20, 20, 20, 12), child: Text('Peminjaman', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: SegmentedButton<String>(
            segments: const [ButtonSegment(value: 'Semua', label: Text('Semua')), ButtonSegment(value: 'Aktif', label: Text('Aktif')), ButtonSegment(value: 'Selesai', label: Text('Selesai'))],
            selected: {vm.filter}, onSelectionChanged: (v) => vm.pilihFilter(v.first),
          )),
          Expanded(child: vm.daftar.isEmpty ? const EmptyView(message: 'Belum ada riwayat peminjaman.') : ListView(
            padding: const EdgeInsets.all(16),
            children: vm.daftar.map((p) {
              Buku? detailBuku;
              for (final item in buku) { if (item.id == p.bukuId) { detailBuku = item; break; } }
              return _PeminjamanCard(
                peminjaman: p,
                buku: detailBuku,
                onKembalikan: () => _konfirmasi(context, vm, p),
              );
            }).toList(),
          )),
        ]));
      });

  void _konfirmasi(BuildContext context, PeminjamanViewModel vm, Peminjaman p) {
    showDialog(context: context, builder: (d) => AlertDialog(
      title: const Text('Kembalikan buku?'),
      content: Text('Tandai "${p.judulBuku}" sudah dikembalikan?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(d), child: const Text('Batal')),
        FilledButton(onPressed: () {
          vm.kembalikan(p.id);
          Navigator.pop(d);
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Buku berhasil dikembalikan.')));
        }, child: const Text('Ya, kembalikan')),
      ],
    ));
  }
}

class _PeminjamanCard extends StatelessWidget {
  final Peminjaman peminjaman;
  final Buku? buku;
  final VoidCallback onKembalikan;
  const _PeminjamanCard({required this.peminjaman, required this.buku, required this.onKembalikan});

  @override
  Widget build(BuildContext context) {
    final aktif = !peminjaman.selesai;
    return Card(margin: const EdgeInsets.only(bottom: 12), child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (buku != null)
          BookCover(imageUrl: buku!.coverUrl, title: peminjaman.judulBuku, width: 64, height: 90)
        else
          const BookCover(imageUrl: '', title: 'BookShelf', width: 64, height: 90),
        const SizedBox(width: 13),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(peminjaman.judulBuku, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          Chip(label: Text(aktif ? 'Dipinjam' : 'Selesai'), backgroundColor: aktif ? Theme.of(context).colorScheme.tertiaryContainer : Theme.of(context).colorScheme.secondaryContainer),
          Text('Peminjam: ${peminjaman.peminjam}'),
          Text('Tanggal pinjam: ${peminjaman.tanggalPinjam}'),
          Text('Batas kembali: ${peminjaman.tanggalKembali}'),
          if (aktif) Align(alignment: Alignment.centerRight, child: TextButton.icon(onPressed: onKembalikan, icon: const Icon(Icons.assignment_turned_in_outlined), label: const Text('Kembalikan buku'))),
        ])),
      ]),
    ));
  }
}
