import 'package:flutter/material.dart';
import '../model/pasien.dart';
import 'pasien_detail.dart';

class PasienItem extends StatelessWidget {
  final Pasien pasien;

  /// Dipanggil saat kembali dari halaman detail.
  /// [dihapus] bernilai true jika data dihapus di halaman detail.
  final void Function(bool dihapus) onSelesai;

  const PasienItem({super.key, required this.pasien, required this.onSelesai});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text("${pasien.nama}"),
          subtitle: Text("No. RM: ${pasien.nomorRm}"),
        ),
      ),
      onTap: () async {
        final hasil = await Navigator.push<bool>(
            context,
            MaterialPageRoute(
                builder: (context) => PasienDetail(pasien: pasien)));
        onSelesai(hasil == true);
      },
    );
  }
}
