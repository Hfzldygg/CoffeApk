import 'package:flutter/material.dart';
import 'service_page.dart';
import 'ganti_oli_page.dart';
import 'tune_up_page.dart';
import 'riwayat_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bengkel Sejahtera"),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _headerInfo(),
            const SizedBox(height: 20),
            const Text(
              "Layanan Bengkel",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _menu(
                  context,
                  icon: Icons.build,
                  title: "Servis",
                  page: const ServicePage(),
                ),
                _menu(
                  context,
                  icon: Icons.oil_barrel,
                  title: "Ganti Oli",
                  page: const GantiOliPage(),
                ),
                _menu(
                  context,
                  icon: Icons.settings,
                  title: "Tune Up",
                  page: const TuneUpPage(),
                ),
                _menu(
                  context,
                  icon: Icons.history,
                  title: "Riwayat",
                  page: const RiwayatPage(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _headerInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.green, Colors.teal]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: const [
          Icon(Icons.motorcycle, size: 60, color: Colors.white),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              "Pesan servis kendaraan dengan mudah, cepat, dan aman langsung dari aplikasi.",
              style: TextStyle(color: Colors.white, fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }

  // ================= MENU CARD =================
  Widget _menu(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget page,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(0.08)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 42, color: Colors.green),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
