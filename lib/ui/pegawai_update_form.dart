import 'package:flutter/material.dart';

import '../helpers/form_validators.dart';
import '../model/pegawai.dart';
import '../service/pegawai_service.dart';

class PegawaiUpdateForm extends StatefulWidget {
  final Pegawai pegawai;

  const PegawaiUpdateForm({Key? key, required this.pegawai}) : super(key: key);

  @override
  State<PegawaiUpdateForm> createState() => _PegawaiUpdateFormState();
}

class _PegawaiUpdateFormState extends State<PegawaiUpdateForm> {
  final _formKey = GlobalKey<FormState>();
  final _nipCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _tanggalLahirCtrl = TextEditingController();
  final _nomorTeleponCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _menyimpan = false;

  @override
  void initState() {
    super.initState();
    setState(() {
      _nipCtrl.text = widget.pegawai.nip;
      _namaCtrl.text = widget.pegawai.nama;
      _tanggalLahirCtrl.text = widget.pegawai.tanggalLahir;
      _nomorTeleponCtrl.text = widget.pegawai.nomorTelepon;
      _emailCtrl.text = widget.pegawai.email;
      // password sengaja dikosongkan: API tidak mengirim password
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ubah Pegawai")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _fieldNip(),
              _fieldNama(),
              _fieldTanggalLahir(),
              _fieldNomorTelepon(),
              _fieldEmail(),
              _fieldPassword(),
              const SizedBox(height: 20),
              _tombolSimpan(),
            ],
          ),
        ),
      ),
    );
  }

  _fieldNip() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "NIP"),
      controller: _nipCtrl,
      validator: (value) => FormValidators.wajib(value, 'NIP'),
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

  _fieldEmail() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Email"),
      keyboardType: TextInputType.emailAddress,
      controller: _emailCtrl,
      validator: FormValidators.email,
    );
  }

  _fieldPassword() {
    return TextFormField(
      decoration: const InputDecoration(
        labelText: "Password baru",
        hintText: "Kosongkan jika tidak diubah",
      ),
      obscureText: true,
      controller: _passwordCtrl,
      validator: (value) => FormValidators.password(value, bolehKosong: true),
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
      final hasil = await PegawaiService.update(
        Pegawai(
          id: widget.pegawai.id,
          nip: _nipCtrl.text,
          nama: _namaCtrl.text,
          tanggalLahir: _tanggalLahirCtrl.text,
          nomorTelepon: _nomorTeleponCtrl.text,
          email: _emailCtrl.text,
          password: _passwordCtrl.text,
        ),
      );
      // perbarui objek yang sedang tampil di halaman detail
      widget.pegawai.nip = hasil.nip;
      widget.pegawai.nama = hasil.nama;
      widget.pegawai.tanggalLahir = hasil.tanggalLahir;
      widget.pegawai.nomorTelepon = hasil.nomorTelepon;
      widget.pegawai.email = hasil.email;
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
