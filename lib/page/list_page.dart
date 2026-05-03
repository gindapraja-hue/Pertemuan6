import 'package:flutter/material.dart';
import 'package:pertemuan4_5/page/pertemuan_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  // Data list pertemuan[cite: 3, 5]
  final List<Pertemuan> pertemuan = [
    Pertemuan(title: 'Pertemuan 1', subtitle: 'Pengenalan Android', icon: Icons.android_rounded),
    Pertemuan(title: 'Pertemuan 2', subtitle: 'Widget & Button', icon: Icons.widgets_rounded),
    Pertemuan(title: 'Pertemuan 3', subtitle: 'Activity & Intent', icon: Icons.ads_click_rounded),
    Pertemuan(title: 'Pertemuan 4', subtitle: 'Toast & AlertDialog', icon: Icons.notification_important_rounded),
    Pertemuan(title: 'Pertemuan 5', subtitle: 'ListView', icon: Icons.view_list_rounded),
    Pertemuan(title: 'Pertemuan 6', subtitle: 'Checkbox', icon: Icons.check_box_rounded),
    Pertemuan(title: 'Pertemuan 7', subtitle: 'Radio Button', icon: Icons.radio_button_checked_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Background soft agar card terlihat menonjol
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          "Daftar Materi",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: pertemuan.length,
        itemBuilder: (context, index) {
          final data = pertemuan[index]; // Mengikuti standar penamaan non-capital
          
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => PertemuanPage(pertemuan: data),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  child: ListTile(
                    leading: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.indigo.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(data.icon, color: Colors.indigo, size: 26),
                    ),
                    title: Text(
                      data.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      data.subtitle,
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Menambahkan atribut Icon agar tampilan list tidak monoton[cite: 3, 5]
class Pertemuan {
  final String title;
  final String subtitle;
  final IconData icon;

  Pertemuan({
    required this.title, 
    required this.subtitle, 
    required this.icon,
  });
}