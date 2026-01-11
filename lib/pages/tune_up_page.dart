import 'package:flutter/material.dart';

class TuneUpPage extends StatefulWidget {
  const TuneUpPage({super.key});

  @override
  State<TuneUpPage> createState() => _TuneUpPageState();
}

class _TuneUpPageState extends State<TuneUpPage> {
  final namaController = TextEditingController();
  final kendaraanController = TextEditingController();
  final catatanController = TextEditingController();

  final List<Map<String, String>> tuneUpList = [];

  void tambahTuneUp() {
    if (namaController.text.isEmpty || kendaraanController.text.isEmpty) return;

    setState(() {
      tuneUpList.add({
        "nama": namaController.text,
        "kendaraan": kendaraanController.text,
        "catatan": catatanController.text,
      });
    });

    namaController.clear();
    kendaraanController.clear();
    catatanController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tune Up Kendaraan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _formInput(),
            const SizedBox(height: 20),
            Expanded(child: _listTuneUp()),
          ],
        ),
      ),
    );
  }

  Widget _formInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardStyle(),
      child: Column(
        children: [
          _input(namaController, "Nama Pelanggan", Icons.person),
          _input(kendaraanController, "Jenis Kendaraan", Icons.motorcycle),
          _input(catatanController, "Catatan Tambahan", Icons.note),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: tambahTuneUp,
              icon: const Icon(Icons.save),
              label: const Text("Simpan Tune Up"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _listTuneUp() {
    if (tuneUpList.isEmpty) {
      return const Center(child: Text("Belum ada data Tune Up"));
    }

    return ListView.builder(
      itemCount: tuneUpList.length,
      itemBuilder: (context, i) {
        final data = tuneUpList[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: _cardStyle(),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.settings, color: Colors.white),
            ),
            title: Text(data["nama"]!),
            subtitle: Text("${data["kendaraan"]}\n${data["catatan"]}"),
            isThreeLine: true,
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                setState(() => tuneUpList.removeAt(i));
              },
            ),
          ),
        );
      },
    );
  }

  Widget _input(TextEditingController c, String hint, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          labelText: hint,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  BoxDecoration _cardStyle() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(0.08)),
      ],
    );
  }
}
