import 'package:flutter/material.dart';
import '../widget/sidebar.dart';
import '../model/poli.dart';
import 'poli_detail.dart';
import 'poli_form.dart';
import 'poli_item.dart';

class PoliPage extends StatefulWidget {
  const PoliPage({super.key});

  @override
  State<PoliPage> createState() => _PoliPageState();
}

class _PoliPageState extends State<PoliPage> {
  // static: data tetap ada saat pindah halaman lewat drawer
  static final List<Poli> _daftarPoli = [
    Poli(namaPoli: "Poli Anak"),
    Poli(namaPoli: "Poli Kandungan"),
    Poli(namaPoli: "Poli Gigi"),
    Poli(namaPoli: "Poli THT"),
  ];

  void _selesai(Poli poli, bool dihapus) {
    setState(() {
      if (dihapus) {
        _daftarPoli.remove(poli);
      }
    });
  }

  Future<void> _tambahPoli() async {
    final poliBaru = await Navigator.push<Poli>(
        context, MaterialPageRoute(builder: (context) => const PoliForm()));

    if (poliBaru == null) return;

    setState(() {
      _daftarPoli.add(poliBaru);
    });

    if (!mounted) return;
    final hasil = await Navigator.push<bool>(context,
        MaterialPageRoute(builder: (context) => PoliDetail(poli: poliBaru)));
    _selesai(poliBaru, hasil == true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text("Data Poli"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: _tambahPoli,
          )
        ],
      ),
      body: ListView(
        children: _daftarPoli
            .map((poli) => PoliItem(
                  poli: poli,
                  onSelesai: (dihapus) => _selesai(poli, dihapus),
                ))
            .toList(),
      ),
    );
  }
}
