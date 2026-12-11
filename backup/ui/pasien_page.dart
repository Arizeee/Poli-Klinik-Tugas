import 'package:flutter/material.dart';
import '../widget/sidebar.dart';
import '../model/pasien.dart';
import 'pasien_detail.dart';
import 'pasien_form.dart';
import 'pasien_item.dart';

class PasienPage extends StatefulWidget {
  const PasienPage({super.key});

  @override
  State<PasienPage> createState() => _PasienPageState();
}

class _PasienPageState extends State<PasienPage> {
  // static: data tetap ada saat pindah halaman lewat drawer
  static final List<Pasien> _daftarPasien = [
    Pasien(
        nomorRm: "RM-0001",
        nama: "Ahmad Fauzi",
        tanggalLahir: "1995-05-10",
        nomorTelepon: "081311112222",
        alamat: "Jl. Merdeka No. 10, Cikarang"),
    Pasien(
        nomorRm: "RM-0002",
        nama: "Dewi Lestari",
        tanggalLahir: "1988-08-17",
        nomorTelepon: "081322223333",
        alamat: "Jl. Industri No. 5, Bekasi"),
    Pasien(
        nomorRm: "RM-0003",
        nama: "Rizky Pratama",
        tanggalLahir: "2001-12-25",
        nomorTelepon: "081333334444",
        alamat: "Jl. Raya Cibarusah No. 20, Bekasi"),
  ];

  void _selesai(Pasien pasien, bool dihapus) {
    setState(() {
      if (dihapus) {
        _daftarPasien.remove(pasien);
      }
    });
  }

  Future<void> _tambahPasien() async {
    final pasienBaru = await Navigator.push<Pasien>(
        context, MaterialPageRoute(builder: (context) => const PasienForm()));

    if (pasienBaru == null) return;

    setState(() {
      _daftarPasien.add(pasienBaru);
    });

    if (!mounted) return;
    final hasil = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
            builder: (context) => PasienDetail(pasien: pasienBaru)));
    _selesai(pasienBaru, hasil == true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text("Data Pasien"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: _tambahPasien,
          )
        ],
      ),
      body: ListView(
        children: _daftarPasien
            .map((pasien) => PasienItem(
                  pasien: pasien,
                  onSelesai: (dihapus) => _selesai(pasien, dihapus),
                ))
            .toList(),
      ),
    );
  }
}
