import 'package:flutter/material.dart';
import '../widget/sidebar.dart';
import '../model/pegawai.dart';
import '../service/pegawai_service.dart';
import 'pegawai_detail.dart';
import 'pegawai_form.dart';
import 'pegawai_item.dart';

class PegawaiPage extends StatefulWidget {
  const PegawaiPage({super.key});

  @override
  State<PegawaiPage> createState() => _PegawaiPageState();
}

class _PegawaiPageState extends State<PegawaiPage> {
  List<Pegawai> _daftarPegawai = [];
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
      final data = await PegawaiService.getAll();
      if (!mounted) return;
      setState(() {
        _daftarPegawai = data;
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

  Future<void> _tambahPegawai() async {
    final pegawaiBaru = await Navigator.push<Pegawai>(
        context, MaterialPageRoute(builder: (context) => const PegawaiForm()));

    if (pegawaiBaru == null) return;
    await _muatData();

    if (!mounted) return;
    await Navigator.push<bool>(
        context,
        MaterialPageRoute(
            builder: (context) => PegawaiDetail(pegawai: pegawaiBaru)));
    _muatData(tampilkanLoading: false);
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
      child: _daftarPegawai.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 120),
                Center(child: Text("Belum ada data pegawai")),
              ],
            )
          : ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: _daftarPegawai
                  .map((pegawai) => PegawaiItem(
                        pegawai: pegawai,
                        onSelesai: (_) => _muatData(tampilkanLoading: false),
                      ))
                  .toList(),
            ),
    );
  }
}
