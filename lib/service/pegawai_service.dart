import '../model/pegawai.dart';
import 'api_client.dart';

class PegawaiService {
  static Future<List<Pegawai>> getAll() async {
    final data = await ApiClient.get('/pegawai');
    return (data as List)
        .map((e) => Pegawai.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<Pegawai> create(Pegawai pegawai) async {
    final data = await ApiClient.post('/pegawai', pegawai.toJson());
    return Pegawai.fromJson(data as Map<String, dynamic>);
  }

  static Future<Pegawai> update(Pegawai pegawai) async {
    final data = await ApiClient.put('/pegawai/${pegawai.id}', pegawai.toJson());
    return Pegawai.fromJson(data as Map<String, dynamic>);
  }

  static Future<void> delete(Pegawai pegawai) async {
    await ApiClient.delete('/pegawai/${pegawai.id}');
  }
}
