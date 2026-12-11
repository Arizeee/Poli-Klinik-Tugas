import 'package:flutter/material.dart';
import '../model/pasien.dart';
import '../service/pasien_service.dart';
import 'pasien_update_form.dart';

class PasienDetail extends StatefulWidget {
  final Pasien pasien;

  const PasienDetail({super.key, required this.pasien});

  @override
  State<PasienDetail> createState() => _PasienDetailState();
}

class _PasienDetailState extends State<PasienDetail> {
  bool _menghapus = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Pasien")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          _baris("Nomor RM", widget.pasien.nomorRm),
          _baris("Nama", widget.pasien.nama),
          _baris("Tanggal Lahir", widget.pasien.tanggalLahir),
          _baris("Nomor Telepon", widget.pasien.nomorTelepon),
          _baris("Alamat", widget.pasien.alamat),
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
                      PasienUpdateForm(pasien: widget.pasien)));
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
      await PasienService.delete(widget.pasien);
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
