import 'package:flutter/material.dart';
import '../../domain/models/buku.dart';
import 'book_cover.dart';

class BookCard extends StatelessWidget {
  final Buku buku;
  final VoidCallback? onTap;
  const BookCard({super.key, required this.buku, this.onTap});

  @override
  Widget build(BuildContext context) => Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                BookCover(
                  imageUrl: buku.coverUrl,
                  title: buku.judul,
                  width: 62,
                  height: 88,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(buku.judul, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 4),
                      Text(buku.penulis, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                      const SizedBox(height: 7),
                      Wrap(spacing: 6, runSpacing: 5, children: [
                        _Tag(text: buku.kategori),
                        _Tag(text: buku.stok > 0 ? 'Stok ${buku.stok}' : 'Habis'),
                      ]),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      );
}

class _Tag extends StatelessWidget {
  final String text;
  const _Tag({required this.text});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(20)),
        child: Text(text, style: TextStyle(fontSize: 10, color: Theme.of(context).colorScheme.onPrimaryContainer)),
      );
}
