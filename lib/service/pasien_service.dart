import '../model/pasien.dart';
import 'api_client.dart';

class PasienService {
  static Future<List<Pasien>> getAll() async {
    final data = await ApiClient.get('/pasien');
    return (data as List)
        .map((e) => Pasien.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<Pasien> create(Pasien pasien) async {
    final data = await ApiClient.post('/pasien', pasien.toJson());
    return Pasien.fromJson(data as Map<String, dynamic>);
  }

  static Future<Pasien> update(Pasien pasien) async {
    final data = await ApiClient.put('/pasien/${pasien.id}', pasien.toJson());
    return Pasien.fromJson(data as Map<String, dynamic>);
  }

  static Future<void> delete(Pasien pasien) async {
    await ApiClient.delete('/pasien/${pasien.id}');
  }
}
