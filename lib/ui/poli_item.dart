import 'package:flutter/material.dart';
import '../model/poli.dart';
import 'poli_detail.dart';

class PoliItem extends StatelessWidget {
  final Poli poli;

  /// Dipanggil saat kembali dari halaman detail.
  /// [dihapus] bernilai true jika data dihapus di halaman detail.
  final void Function(bool dihapus) onSelesai;

  const PoliItem({super.key, required this.poli, required this.onSelesai});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text("${poli.namaPoli}"),
        ),
      ),
      onTap: () async {
        final hasil = await Navigator.push<bool>(context,
            MaterialPageRoute(builder: (context) => PoliDetail(poli: poli)));
        onSelesai(hasil == true);
      },
    );
  }
}
