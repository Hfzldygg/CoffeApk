import 'package:flutter/material.dart';
import 'service_page.dart';
import 'ganti_oli_page.dart';
import 'tune_up_page.dart';
import 'riwayat_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bengkel Sejahtera")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _menu(context, Icons.build, "Servis", const ServicePage()),
            _menu(context, Icons.oil_barrel, "Ganti Oli", const GantiOliPage()),
            _menu(context, Icons.settings, "Tune Up", const TuneUpPage()),
            _menu(context, Icons.history, "Riwayat", const RiwayatPage()),
          ],
        ),
      ),
    );
  }

  Widget _menu(BuildContext c, IconData i, String t, Widget page) {
    return InkWell(
      onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [
            BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(0.08)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(i, size: 42, color: Colors.green),
            const SizedBox(height: 10),
            Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
