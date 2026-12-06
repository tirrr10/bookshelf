import 'package:flutter/material.dart';

/// Menampilkan sampul buku dari URL. Jika gambar gagal dimuat,
/// widget menampilkan placeholder agar layout tetap rapi.
class BookCover extends StatelessWidget {
  final String imageUrl;
  final String title;
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const BookCover({
    super.key,
    required this.imageUrl,
    required this.title,
    this.width = 72,
    this.height = 104,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(9);
    if (imageUrl.isEmpty) {
      return ClipRRect(borderRadius: radius, child: _placeholder(context, loading: false));
    }
    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        width: width,
        height: height,
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return _placeholder(context, loading: true);
          },
          errorBuilder: (context, error, stackTrace) =>
              _placeholder(context, loading: false),
        ),
      ),
    );
  }

  Widget _placeholder(BuildContext context, {required bool loading}) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: width,
      height: height,
      color: colors.surfaceContainerHighest,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(6),
      child: loading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.menu_book_rounded, color: colors.primary, size: 26),
                const SizedBox(height: 4),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: colors.onSurface, fontSize: 9),
                ),
              ],
            ),
    );
  }
}
