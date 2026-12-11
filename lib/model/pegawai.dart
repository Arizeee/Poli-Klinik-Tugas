class Pegawai {
  int? id;
  String nip;
  String nama;
  String tanggalLahir;
  String nomorTelepon;
  String email;

  /// Hanya dipakai untuk mengirim password baru. API tidak pernah
  /// mengembalikan password, jadi dari server nilainya selalu kosong.
  String password;

  Pegawai({
    this.id,
    required this.nip,
    required this.nama,
    required this.tanggalLahir,
    required this.nomorTelepon,
    required this.email,
    this.password = '',
  });

  factory Pegawai.fromJson(Map<String, dynamic> json) => Pegawai(
        id: int.tryParse('${json['id']}'),
        nip: (json['nip'] ?? '').toString(),
        nama: (json['nama'] ?? '').toString(),
        tanggalLahir: (json['tanggal_lahir'] ?? '').toString(),
        nomorTelepon: (json['nomor_telepon'] ?? '').toString(),
        email: (json['email'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'nip': nip,
      'nama': nama,
      'tanggal_lahir': tanggalLahir,
      'nomor_telepon': nomorTelepon,
      'email': email,
    };
    // password kosong = tidak diubah (saat edit)
    if (password.isNotEmpty) {
      data['password'] = password;
    }
    return data;
  }
}
