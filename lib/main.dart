import 'package:flutter/material.dart';
import 'package:pertemuan4_5/page/beranda_page.dart';
import 'package:pertemuan4_5/page/list_page.dart';
import 'package:pertemuan4_5/page/profile_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Daftar halaman navigasi[cite: 3, 5]
  final List<Widget> _page = [
    const BerandaPage(),
    const ProfilePage(),
    const ListPage(),
  ];

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true, // Mengaktifkan Material 3 untuk desain lebih modern
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        // Menambahkan animasi transisi antar halaman agar lebih interaktif
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: _page[currentPage],
        ),
        // Desain floating navigation bar yang profesional
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20), // Jarak dari tepi layar
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30), // Sudut melengkung profesional
              boxShadow: [
                BoxShadow(
                  color: Colors.indigo.withOpacity(0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                child: SalomonBottomBar(
                  currentIndex: currentPage,
                  onTap: (i) => setState(() => currentPage = i),
                  // Padding item yang rapat dan elegan
                  itemPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  items: [
                    // Navigasi Beranda[cite: 3, 5]
                    SalomonBottomBarItem(
                      icon: const Icon(Icons.home_rounded, size: 28),
                      title: const Text("Beranda"),
                      selectedColor: Colors.indigo,
                    ),
                    // Navigasi Profile[cite: 3, 5]
                    SalomonBottomBarItem(
                      icon: const Icon(Icons.person_rounded, size: 28),
                      title: const Text("Profile"),
                      selectedColor: Colors.indigo,
                    ),
                    // Navigasi List[cite: 3, 5]
                    SalomonBottomBarItem(
                      icon: const Icon(Icons.grid_view_rounded, size: 28),
                      title: const Text("List"),
                      selectedColor: Colors.indigo,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}