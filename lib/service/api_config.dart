class ApiConfig {
  // Ganti sesuai tempat aplikasi dijalankan:
  //  - Emulator Android          : http://10.0.2.2:8000/api
  //  - HP asli (satu WiFi)       : http://IP_LAPTOP:8000/api  (contoh 192.168.1.5)
  //  - Chrome / Windows / iOS sim: http://127.0.0.1:8000/api
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  static const Map<String, String> headers = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  static const Duration timeout = Duration(seconds: 15);
}
