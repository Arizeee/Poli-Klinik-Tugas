import 'package:flutter/material.dart';
import '../model/pegawai.dart';
import 'pegawai_update_form.dart';

class PegawaiDetail extends StatefulWidget {
  final Pegawai pegawai;

  const PegawaiDetail({super.key, required this.pegawai});

  @override
  State<PegawaiDetail> createState() => _PegawaiDetailState();
}

class _PegawaiDetailState extends State<PegawaiDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Pegawai")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          _baris("NIP", widget.pegawai.nip),
          _baris("Nama", widget.pegawai.nama),
          _baris("Tanggal Lahir", widget.pegawai.tanggalLahir),
          _baris("Nomor Telepon", widget.pegawai.nomorTelepon),
          _baris("Email", widget.pegawai.email),
          _baris("Password", widget.pegawai.password),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _tombolUbah(),
              _tombolHapus(),
            ],
          )
        ],
      ),
    );
  }

  _baris(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Text("$label : $nilai", style: const TextStyle(fontSize: 18)),
    );
  }

  _tombolUbah() {
    return ElevatedButton(
        onPressed: () async {
          final berubah = await Navigator.push<bool>(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      PegawaiUpdateForm(pegawai: widget.pegawai)));
          if (berubah == true) {
            setState(() {});
          }
        },
        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
        child: const Text("Ubah"));
  }

  _tombolHapus() {
    return ElevatedButton(
        onPressed: () async {
          final yakin = await showDialog<bool>(
            context: context,
            builder: (dialogContext) => AlertDialog(
              content: const Text("Yakin ingin menghapus data ini?"),
              actions: [
                // tombol ya
                ElevatedButton(
                  onPressed: () => Navigator.pop(dialogContext, true),
                  child: const Text("YA"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
                // tombol batal
                ElevatedButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: const Text("Tidak"),
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.green),
                )
              ],
            ),
          );
          if (yakin == true && mounted) {
            Navigator.pop(context, true);
          }
        },
        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
        child: const Text("Hapus"));
  }
}
