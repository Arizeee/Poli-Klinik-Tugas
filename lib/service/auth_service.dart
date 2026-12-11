import 'api_client.dart';
import '../helpers/user_info.dart';

class AuthService {
  static Future<void> login(String username, String password) async {
    final response = await ApiClient.post('/login', {
      'username': username.trim(),
      'password': password,
    });

    if (response is! Map<String, dynamic> ||
        response['token'] == null ||
        response['user'] is! Map) {
      throw ApiException('Respons login dari server tidak sesuai.');
    }

    final user = Map<String, dynamic>.from(response['user'] as Map);
    await UserInfo.save(
      token: response['token'].toString(),
      userId: user['id'].toString(),
      username: (user['username'] ?? user['nama'] ?? username).toString(),
    );
  }

  static Future<void> logout() async {
    try {
      await ApiClient.post('/logout', const <String, dynamic>{});
    } finally {
      await UserInfo.clear();
    }
  }
}
