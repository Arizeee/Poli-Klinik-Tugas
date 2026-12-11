import 'package:flutter/material.dart';
import '../widget/sidebar.dart';
import '../model/pasien.dart';
import '../service/pasien_service.dart';
import 'pasien_detail.dart';
import 'pasien_form.dart';
import 'pasien_item.dart';

class PasienPage extends StatefulWidget {
  const PasienPage({super.key});

  @override
  State<PasienPage> createState() => _PasienPageState();
}

class _PasienPageState extends State<PasienPage> {
  List<Pasien> _daftarPasien = [];
  bool _memuat = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  Future<void> _muatData({bool tampilkanLoading = true}) async {
    if (tampilkanLoading) {
      setState(() {
        _memuat = true;
        _error = null;
      });
    }
    try {
      final data = await PasienService.getAll();
      if (!mounted) return;
      setState(() {
        _daftarPasien = data;
        _memuat = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _memuat = false;
      });
    }
  }

  Future<void> _tambahPasien() async {
    final pasienBaru = await Navigator.push<Pasien>(
        context, MaterialPageRoute(builder: (context) => const PasienForm()));

    if (pasienBaru == null) return;
    await _muatData();

    if (!mounted) return;
    await Navigator.push<bool>(
        context,
        MaterialPageRoute(
            builder: (context) => PasienDetail(pasien: pasienBaru)));
    _muatData(tampilkanLoading: false);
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
      body: _isi(),
    );
  }

  Widget _isi() {
    if (_memuat) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                  onPressed: _muatData, child: const Text("Coba Lagi")),
            ],
          ),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: () => _muatData(tampilkanLoading: false),
      child: _daftarPasien.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 120),
                Center(child: Text("Belum ada data pasien")),
              ],
            )
          : ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: _daftarPasien
                  .map((pasien) => PasienItem(
                        pasien: pasien,
                        onSelesai: (_) => _muatData(tampilkanLoading: false),
                      ))
                  .toList(),
            ),
    );
  }
}
