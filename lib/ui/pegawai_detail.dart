import 'package:flutter/material.dart';
import '../model/pegawai.dart';
import '../service/pegawai_service.dart';
import 'pegawai_update_form.dart';

class PegawaiDetail extends StatefulWidget {
  final Pegawai pegawai;

  const PegawaiDetail({super.key, required this.pegawai});

  @override
  State<PegawaiDetail> createState() => _PegawaiDetailState();
}

class _PegawaiDetailState extends State<PegawaiDetail> {
  bool _menghapus = false;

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
          _baris("Password", "********"),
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
        onPressed: _menghapus
            ? null
            : () async {
                final yakin = await showDialog<bool>(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    content: const Text("Yakin ingin menghapus data ini?"),
                    actions: [
                      // tombol ya
                      ElevatedButton(
                        onPressed: () => Navigator.pop(dialogContext, true),
                        child: const Text("YA"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red),
                      ),
                      // tombol batal
                      ElevatedButton(
                        onPressed: () => Navigator.pop(dialogContext, false),
                        child: const Text("Tidak"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green),
                      )
                    ],
                  ),
                );
                if (yakin == true) {
                  await _hapus();
                }
              },
        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
        child: const Text("Hapus"));
  }

  Future<void> _hapus() async {
    setState(() => _menghapus = true);
    try {
      await PegawaiService.delete(widget.pegawai);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _menghapus = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
