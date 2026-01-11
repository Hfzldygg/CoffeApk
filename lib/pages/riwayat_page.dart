import 'package:flutter/material.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final riwayat = [
      {
        "nama": "Andi",
        "layanan": "Servis Mesin",
        "tanggal": "10 Jan 2026",
        "status": "Selesai",
      },
      {
        "nama": "Budi",
        "layanan": "Ganti Oli",
        "tanggal": "08 Jan 2026",
        "status": "Diproses",
      },
      {
        "nama": "Rina",
        "layanan": "Tune Up",
        "tanggal": "05 Jan 2026",
        "status": "Selesai",
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat Servis")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: riwayat.length,
        itemBuilder: (context, i) {
          final data = riwayat[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(blurRadius: 8, color: Colors.black.withOpacity(0.08)),
              ],
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: data["status"] == "Selesai"
                    ? Colors.green
                    : Colors.orange,
                child: const Icon(Icons.motorcycle, color: Colors.white),
              ),
              title: Text(data["nama"]!),
              subtitle: Text("${data["layanan"]}\n${data["tanggal"]}"),
              isThreeLine: true,
              trailing: Chip(
                label: Text(
                  data["status"]!,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: data["status"] == "Selesai"
                    ? Colors.green
                    : Colors.orange,
              ),
            ),
          );
        },
      ),
    );
  }
}
