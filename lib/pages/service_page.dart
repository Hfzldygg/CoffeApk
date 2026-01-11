import 'package:flutter/material.dart';

class ServicePage extends StatefulWidget {
  const ServicePage({super.key});

  @override
  State<ServicePage> createState() => _ServicePageState();
}

class _ServicePageState extends State<ServicePage> {
  final services = [];
  final nama = TextEditingController();
  final kendaraan = TextEditingController();
  final keluhan = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Servis Kendaraan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _formInput(),
            const SizedBox(height: 20),
            Expanded(child: _listServis()),
          ],
        ),
      ),
    );
  }

  Widget _formInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(0.08)),
        ],
      ),
      child: Column(
        children: [
          _input(nama, "Nama Pelanggan", Icons.person),
          _input(kendaraan, "Kendaraan", Icons.motorcycle),
          _input(keluhan, "Keluhan", Icons.report_problem),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text("Simpan"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () {
                setState(() {
                  services.add({
                    "nama": nama.text,
                    "kendaraan": kendaraan.text,
                    "keluhan": keluhan.text,
                  });
                });
                nama.clear();
                kendaraan.clear();
                keluhan.clear();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _listServis() {
    return ListView.builder(
      itemCount: services.length,
      itemBuilder: (context, i) {
        final s = services[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(blurRadius: 8, color: Colors.black.withOpacity(0.06)),
            ],
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green,
              child: const Icon(Icons.motorcycle, color: Colors.white),
            ),
            title: Text(s["nama"]),
            subtitle: Text("${s["kendaraan"]}\n${s["keluhan"]}"),
            isThreeLine: true,
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => setState(() => services.removeAt(i)),
            ),
          ),
        );
      },
    );
  }

  Widget _input(TextEditingController c, String h, IconData i) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          prefixIcon: Icon(i),
          labelText: h,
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
}
