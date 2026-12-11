import 'package:flutter/material.dart';
import '../widget/sidebar.dart';
import '../model/poli.dart';
import '../service/poli_service.dart';
import 'poli_detail.dart';
import 'poli_form.dart';
import 'poli_item.dart';

class PoliPage extends StatefulWidget {
  const PoliPage({super.key});

  @override
  State<PoliPage> createState() => _PoliPageState();
}

class _PoliPageState extends State<PoliPage> {
  List<Poli> _daftarPoli = [];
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
      final data = await PoliService.getAll();
      if (!mounted) return;
      setState(() {
        _daftarPoli = data;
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

  Future<void> _tambahPoli() async {
    final poliBaru = await Navigator.push<Poli>(
        context, MaterialPageRoute(builder: (context) => const PoliForm()));

    if (poliBaru == null) return;
    await _muatData();

    if (!mounted) return;
    await Navigator.push<bool>(context,
        MaterialPageRoute(builder: (context) => PoliDetail(poli: poliBaru)));
    _muatData(tampilkanLoading: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text("Data Poli"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: _tambahPoli,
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
      child: _daftarPoli.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 120),
                Center(child: Text("Belum ada data poli")),
              ],
            )
          : ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: _daftarPoli
                  .map((poli) => PoliItem(
                        poli: poli,
                        onSelesai: (_) => _muatData(tampilkanLoading: false),
                      ))
                  .toList(),
            ),
    );
  }
}
