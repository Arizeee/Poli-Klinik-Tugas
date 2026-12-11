import 'package:flutter/material.dart';
import '../widget/sidebar.dart';
import '../model/pegawai.dart';
import 'pegawai_detail.dart';
import 'pegawai_form.dart';
import 'pegawai_item.dart';

class PegawaiPage extends StatefulWidget {
  const PegawaiPage({super.key});

  @override
  State<PegawaiPage> createState() => _PegawaiPageState();
}

class _PegawaiPageState extends State<PegawaiPage> {
  // static: data tetap ada saat pindah halaman lewat drawer
  static final List<Pegawai> _daftarPegawai = [
    Pegawai(
        nip: "198501012010011001",
        nama: "Budi Santoso",
        tanggalLahir: "1985-01-01",
        nomorTelepon: "081234567890",
        email: "budi@klinik.com",
        password: "budi123"),
    Pegawai(
        nip: "199002022015022002",
        nama: "Siti Aminah",
        tanggalLahir: "1990-02-02",
        nomorTelepon: "081298765432",
        email: "siti@klinik.com",
        password: "siti123"),
    Pegawai(
        nip: "199203032018031003",
        nama: "Andi Wijaya",
        tanggalLahir: "1992-03-03",
        nomorTelepon: "085711112222",
        email: "andi@klinik.com",
        password: "andi123"),
  ];

  void _selesai(Pegawai pegawai, bool dihapus) {
    setState(() {
      if (dihapus) {
        _daftarPegawai.remove(pegawai);
      }
    });
  }

  Future<void> _tambahPegawai() async {
    final pegawaiBaru = await Navigator.push<Pegawai>(
        context, MaterialPageRoute(builder: (context) => const PegawaiForm()));

    if (pegawaiBaru == null) return;

    setState(() {
      _daftarPegawai.add(pegawaiBaru);
    });

    if (!mounted) return;
    final hasil = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
            builder: (context) => PegawaiDetail(pegawai: pegawaiBaru)));
    _selesai(pegawaiBaru, hasil == true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text("Data Pegawai"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: _tambahPegawai,
          )
        ],
      ),
      body: ListView(
        children: _daftarPegawai
            .map((pegawai) => PegawaiItem(
                  pegawai: pegawai,
                  onSelesai: (dihapus) => _selesai(pegawai, dihapus),
                ))
            .toList(),
      ),
    );
  }
}
