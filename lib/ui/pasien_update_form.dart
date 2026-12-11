import 'package:flutter/material.dart';

import '../helpers/form_validators.dart';
import '../model/pasien.dart';
import '../service/pasien_service.dart';

class PasienUpdateForm extends StatefulWidget {
  final Pasien pasien;

  const PasienUpdateForm({Key? key, required this.pasien}) : super(key: key);

  @override
  State<PasienUpdateForm> createState() => _PasienUpdateFormState();
}

class _PasienUpdateFormState extends State<PasienUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _nomorRmCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tanggalLahirCtrl = TextEditingController();
  final _nomorTeleponCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();
  bool _menyimpan = false;

  @override
  void initState() {
    super.initState();
    setState(() {
      _nomorRmCtrl.text = widget.pasien.nomorRm;
      _namaCtrl.text = widget.pasien.nama;
      _tanggalLahirCtrl.text = widget.pasien.tanggalLahir;
      _nomorTeleponCtrl.text = widget.pasien.nomorTelepon;
      _alamatCtrl.text = widget.pasien.alamat;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Pasien")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _fieldNomorRm(),
              _fieldNama(),
              _fieldTanggalLahir(),
              _fieldNomorTelepon(),
              _fieldAlamat(),
              const SizedBox(height: 20),
              _tombolSimpan(),
            ],
          ),
        ),
      ),
    );
  }

  _fieldNomorRm() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Nomor RM"),
      controller: _nomorRmCtrl,
      validator: (value) => FormValidators.wajib(value, 'Nomor RM'),
    );
  }

  _fieldNama() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Nama"),
      controller: _namaCtrl,
      validator: (value) => FormValidators.wajib(value, 'Nama'),
    );
  }

  _fieldTanggalLahir() {
    return TextFormField(
      decoration: const InputDecoration(
        labelText: "Tanggal Lahir",
        hintText: "YYYY-MM-DD",
      ),
      controller: _tanggalLahirCtrl,
      validator: FormValidators.tanggal,
    );
  }

  _fieldNomorTelepon() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Nomor Telepon"),
      keyboardType: TextInputType.phone,
      controller: _nomorTeleponCtrl,
      validator: (value) => FormValidators.wajib(value, 'Nomor telepon'),
    );
  }

  _fieldAlamat() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Alamat"),
      controller: _alamatCtrl,
      validator: (value) => FormValidators.wajib(value, 'Alamat'),
    );
  }

  _tombolSimpan() {
    return ElevatedButton(
      onPressed: _menyimpan ? null : _simpan,
      child: Text(_menyimpan ? "Menyimpan..." : "Simpan Perubahan"),
    );
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _menyimpan = true);
    try {
      final hasil = await PasienService.update(
        Pasien(
          id: widget.pasien.id,
          nomorRm: _nomorRmCtrl.text,
          nama: _namaCtrl.text,
          tanggalLahir: _tanggalLahirCtrl.text,
          nomorTelepon: _nomorTeleponCtrl.text,
          alamat: _alamatCtrl.text,
        ),
      );
      // perbarui objek yang sedang tampil di halaman detail
      widget.pasien.nomorRm = hasil.nomorRm;
      widget.pasien.nama = hasil.nama;
      widget.pasien.tanggalLahir = hasil.tanggalLahir;
      widget.pasien.nomorTelepon = hasil.nomorTelepon;
      widget.pasien.alamat = hasil.alamat;
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
}
