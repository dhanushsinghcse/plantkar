import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config.dart';

class ApiResult {
  final bool success;
  final String message;
  final Map<String, dynamic> data;
  ApiResult(this.success, this.message, this.data);
}

class ApiService {
  static Future<String?> getToken() async =>
      (await SharedPreferences.getInstance()).getString('token');

  static Future<void> _saveToken(String t) async =>
      (await SharedPreferences.getInstance()).setString('token', t);

  static Future<void> logout() async =>
      (await SharedPreferences.getInstance()).remove('token');

  static Future<ApiResult> _post(String file, Map<String, dynamic> body,
      {bool auth = false}) async {
    try {
      final headers = {'Content-Type': 'application/json'};
      if (auth) headers['X-Auth-Token'] = await getToken() ?? '';
      final res = await http
          .post(Uri.parse('${AppConfig.baseUrl}/$file'),
              headers: headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: 15));
      final json = jsonDecode(res.body) as Map<String, dynamic>;
      return ApiResult(json['success'] == true, json['message'] ?? '', json);
    } catch (e) {
      return ApiResult(false, 'Cannot reach server. Check Laragon & baseUrl.', {});
    }
  }

  static Future<ApiResult> login(String email, String password) async {
    final r = await _post('login.php', {'email': email, 'password': password});
    if (r.success) await _saveToken(r.data['token']);
    return r;
  }

  static Future<ApiResult> register(Map<String, dynamic> body) async {
    final r = await _post('register.php', body);
    if (r.success) await _saveToken(r.data['token']);
    return r;
  }

  static Future<ApiResult> getProfile() async {
    try {
      final res = await http.get(Uri.parse('${AppConfig.baseUrl}/profile.php'),
          headers: {'X-Auth-Token': await getToken() ?? ''}).timeout(const Duration(seconds: 15));
      final json = jsonDecode(res.body) as Map<String, dynamic>;
      return ApiResult(json['success'] == true, json['message'] ?? '', json);
    } catch (e) {
      return ApiResult(false, 'Cannot reach server.', {});
    }
  }

  static Future<ApiResult> updateProfile(Map<String, dynamic> body) =>
      _post('profile.php', body, auth: true);

  static Future<ApiResult> recommend(
          String soil, String month, String weather, String water) =>
      _post('recommend.php',
          {'soil': soil, 'month': month, 'weather': weather, 'water': water},
          auth: true);
}
