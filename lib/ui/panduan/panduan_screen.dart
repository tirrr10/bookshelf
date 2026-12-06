import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/buku_repository.dart';
import '../../data/repositories/tips_repository.dart';
import '../../domain/models/buku.dart';
import '../../domain/models/tips_baca.dart';
import '../core/book_cover.dart';
import '../core/state_views.dart';
import 'panduan_view_model.dart';

class PanduanScreen extends StatelessWidget {
  const PanduanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PanduanViewModel(
        repository: context.read<TipsRepository>(),
      )..load(),
      child: const _PanduanContent(),
    );
  }
}

class _PanduanContent extends StatelessWidget {
  const _PanduanContent();

  @override
  Widget build(BuildContext context) {
    return Consumer<PanduanViewModel>(
      builder: (context, vm, child) {
        if (vm.isLoading) {
          return const LoadingView();
        }

        if (vm.error.isNotEmpty) {
          return ErrorView(
            message: vm.error,
            onRetry: vm.load,
          );
        }

        final rekomendasi =
            context.watch<BukuRepository>().semua.take(4).toList();

        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 5),
                child: Text(
                  'Panduan Membaca',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: Text(
                  'Bangun kebiasaan membaca dengan langkah sederhana.',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              if (rekomendasi.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 0, 20, 9),
                  child: Text(
                    'Mulai dari buku pilihan',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                SizedBox(
                  height: 132,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemCount: rekomendasi.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      return _MiniBook(
                        buku: rekomendasi[index],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: TextField(
                  onChanged: vm.setKataKunci,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Cari tips membaca...',
                  ),
                ),
              ),
              Expanded(
                child: vm.tersaring.isEmpty
                    ? const EmptyView(
                        message: 'Tips tidak ditemukan.',
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          24,
                        ),
                        itemCount: vm.tersaring.length,
                        itemBuilder: (context, index) {
                          final tips = vm.tersaring[index];

                          return _TipsCard(
                            tips: tips,
                            vm: vm,
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MiniBook extends StatelessWidget {
  final Buku buku;

  const _MiniBook({
    required this.buku,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      child: Column(
        children: [
          BookCover(
            imageUrl: buku.coverUrl,
            title: buku.judul,
            width: 72,
            height: 98,
          ),
          const SizedBox(height: 5),
          Text(
            buku.judul,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _TipsCard extends StatelessWidget {
  final TipsBaca tips;
  final PanduanViewModel vm;

  const _TipsCard({
    required this.tips,
    required this.vm,
  });

  void _bukaDetail(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tips.judul,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(tips.isi),
                const SizedBox(height: 14),
                Text(
                  '${tips.kategori} • ${tips.estimasiMenit} menit baca',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final tersimpan = vm.apakahTersimpan(tips.id);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => _bukaDetail(context),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.lightbulb_outline),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tips.judul,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(tips.ringkasan),
                    const SizedBox(height: 8),
                    Text(
                      '${tips.kategori} • ${tips.estimasiMenit} menit baca',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => vm.toggleSimpan(tips.id),
                icon: Icon(
                  tersimpan ? Icons.bookmark : Icons.bookmark_border,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
