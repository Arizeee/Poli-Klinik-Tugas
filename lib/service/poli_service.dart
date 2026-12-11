import '../model/poli.dart';
import 'api_client.dart';

class PoliService {
  static Future<List<Poli>> getAll() async {
    final data = await ApiClient.get('/poli');
    return (data as List)
        .map((e) => Poli.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<Poli> create(Poli poli) async {
    final data = await ApiClient.post('/poli', poli.toJson());
    return Poli.fromJson(data as Map<String, dynamic>);
  }

  static Future<Poli> update(Poli poli) async {
    final data = await ApiClient.put('/poli/${poli.id}', poli.toJson());
    return Poli.fromJson(data as Map<String, dynamic>);
  }

  static Future<void> delete(Poli poli) async {
    await ApiClient.delete('/poli/${poli.id}');
  }
}
