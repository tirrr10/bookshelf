import 'package:flutter/material.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});
  @override Widget build(BuildContext context) => const Center(child: CircularProgressIndicator());
}
class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const ErrorView({super.key, required this.message, required this.onRetry});
  @override Widget build(BuildContext context) => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.error_outline, size: 42), const SizedBox(height: 8), Text(message, textAlign: TextAlign.center), TextButton(onPressed: onRetry, child: const Text('Coba lagi'))]));
}
class EmptyView extends StatelessWidget {
  final String message;
  const EmptyView({super.key, required this.message});
  @override Widget build(BuildContext context) => Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.inbox_outlined, size: 46, color: Theme.of(context).colorScheme.secondary), const SizedBox(height: 8), Text(message, textAlign: TextAlign.center)])));
}
