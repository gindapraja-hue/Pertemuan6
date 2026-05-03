import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  // State untuk melacak index kartu yang sedang di-hover/tekan
  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Latar belakang abu-abu muda yang bersih[cite: 3]
      appBar: AppBar(
        elevation: 0,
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
          "Dashboard CRUD Data",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Selamat Datang!",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              "Kelola data dengan Fokus, Tepat, Cepat, dan mudah.",
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
            const SizedBox(height: 30),
            
            // Kartu Menu dengan Efek 3D
            _build3DActionCard(
              index: 0,
              title: "Submit Data",
              subtitle: "Tambahkan catatan baru ke sistem",
              icon: Icons.cloud_upload_rounded,
              gradient: [Colors.green, Colors.teal],
              onTap: () => _handleShowSubmit(),
            ),
            
            _build3DActionCard(
              index: 1,
              title: "Hapus Data",
              subtitle: "Bersihkan data yang tidak diperlukan",
              icon: Icons.delete_sweep_rounded,
              gradient: [Colors.redAccent, Colors.orangeAccent],
              onTap: () => _handleShowDelete(),
            ),
            
            _build3DActionCard(
              index: 2,
              title: "Informasi Sistem",
              subtitle: "Lihat status aplikasi saat ini",
              icon: Icons.info_outline_rounded,
              gradient: [Colors.blueGrey, Colors.grey],
              onTap: () => _handleShowInfo(),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi Helper untuk Card dengan Animasi 3D
  Widget _build3DActionCard({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    bool isHovered = hoveredIndex == index;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: GestureDetector(
        // Logika Interaktif: Mendeteksi sentuhan/hover
        onTapDown: (_) => setState(() => hoveredIndex = index),
        onTapUp: (_) => setState(() => hoveredIndex = null),
        onTapCancel: () => setState(() => hoveredIndex = null),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          // Efek Transformasi 3D: Mengangkat ke atas (Y) dan memperbesar sedikit (Scale)
          transform: isHovered 
              ? (Matrix4.identity()
                  ..translate(0, -10, 0) 
                  ..scale(1.02)) 
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                // Bayangan menjadi lebih tebal dan turun saat kartu "terangkat"
                color: isHovered 
                    ? gradient[0].withOpacity(0.3) 
                    : Colors.black.withOpacity(0.05),
                blurRadius: isHovered ? 25 : 10,
                offset: isHovered ? const Offset(0, 15) : const Offset(0, 5),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              splashColor: gradient[0].withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    // Ikon dengan Container Bulat yang Elegan[cite: 2]
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: gradient),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: gradient[0].withOpacity(0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(icon, color: Colors.white, size: 30),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            style: TextStyle(color: Colors.grey[600], fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey, size: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Logika Notifikasi dan Dialog[cite: 2, 4]
  void _handleShowSubmit() {
    SimpleAlertDialog.show(
      context,
      assetImagepath: AnimatedImage.confirm,
      buttonsColor: Colors.green,
      title: AlertTitleText("Konfirmasi"),
      content: AlertContentText("Simpan data ke server?"),
      onConfirmButtonPressed: (ctx) {
        CherryToast.success(
          title: const Text("Berhasil!", style: TextStyle(fontWeight: FontWeight.bold)),
          displayIcon: true,
          description: const Text("Data telah tersimpan aman"),
          animationType: AnimationType.fromTop,
        ).show(context);
        Navigator.pop(context);
      },
    );
  }

  void _handleShowDelete() {
    SimpleAlertDialog.show(
      context,
      assetImagepath: AnimatedImage.warning,
      buttonsColor: Colors.redAccent,
      title: AlertTitleText("Hapus Data"),
      content: AlertContentText("Aksi ini tidak dapat dibatalkan!"),
      onConfirmButtonPressed: (ctx) {
        CherryToast.error(
          title: const Text("Dihapus", style: TextStyle(fontWeight: FontWeight.bold)),
          displayIcon: true,
          description: const Text("Data berhasil dibersihkan"),
          animationType: AnimationType.fromRight,
        ).show(context);
        Navigator.pop(context);
      },
    );
  }

  void _handleShowInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Status Sistem"),
        content: const Text("Aplikasi berjalan optimal pada versi 2.1.0."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Tutup")),
        ],
      ),
    );
  }
}