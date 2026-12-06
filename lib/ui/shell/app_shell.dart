import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../katalog/katalog_screen.dart';
import '../peminjaman/peminjaman_screen.dart';
import '../panduan/panduan_screen.dart';

/// Kerangka navigasi empat tab menggunakan NavigationBar dan IndexedStack.
class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override State<AppShell> createState() => _AppShellState();
}
class _AppShellState extends State<AppShell> {
  int _indeks = 0;
  void _pindahKeKatalog() => setState(() => _indeks = 1);
  @override Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: _indeks, children: [
      HomeScreen(onBukaKatalog: _pindahKeKatalog),
      const KatalogScreen(),
      const PeminjamanScreen(),
      const PanduanScreen(),
    ]),
    bottomNavigationBar: NavigationBar(selectedIndex: _indeks, onDestinationSelected: (nilai) => setState(() => _indeks = nilai), destinations: const [
      NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
      NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Katalog'),
      NavigationDestination(icon: Icon(Icons.bookmark_outline), selectedIcon: Icon(Icons.bookmark), label: 'Pinjaman'),
      NavigationDestination(icon: Icon(Icons.lightbulb_outline), selectedIcon: Icon(Icons.lightbulb), label: 'Panduan'),
    ]),
  );
}
