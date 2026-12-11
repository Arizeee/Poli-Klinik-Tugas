import 'package:flutter/material.dart';
import '../model/pegawai.dart';
import 'pegawai_detail.dart';

class PegawaiItem extends StatelessWidget {
  final Pegawai pegawai;

  /// Dipanggil saat kembali dari halaman detail.
  /// [dihapus] bernilai true jika data dihapus di halaman detail.
  final void Function(bool dihapus) onSelesai;

  const PegawaiItem({super.key, required this.pegawai, required this.onSelesai});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text("${pegawai.nama}"),
          subtitle: Text("NIP: ${pegawai.nip}"),
        ),
      ),
      onTap: () async {
        final hasil = await Navigator.push<bool>(
            context,
            MaterialPageRoute(
                builder: (context) => PegawaiDetail(pegawai: pegawai)));
        onSelesai(hasil == true);
      },
    );
  }
}
