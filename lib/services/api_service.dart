import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';
import '../models/login_model.dart';
import '../models/scan_result_model.dart';
import '../models/history_model.dart';

class ApiService {
  static Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.tokenKey);
  }

  static Map<String, String> _headers({String? token}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  // ─── LOGIN ───────────────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final uri = Uri.parse('${AppConstants.baseUrl}${AppConstants.loginEndpoint}');
      final response = await http
          .post(
            uri,
            headers: _headers(),
            body: jsonEncode({'username': username, 'password': password}),
          )
          .timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final model = LoginModel.fromJson(data);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(AppConstants.tokenKey, model.token);
        await prefs.setString(AppConstants.userKey, username);
        return {'success': true, 'data': model};
      }
      return {'success': false, 'message': data['message'] ?? 'Login gagal'};
    } catch (e) {
      return {'success': false, 'message': 'Koneksi gagal: $e'};
    }
  }

  // ─── SCAN BARCODE ─────────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> scanBarcode({required String barcode}) async {
    try {
      final token = await _getToken();
      final uri = Uri.parse('${AppConstants.baseUrl}${AppConstants.scanBarcodeEndpoint}');
      final response = await http
          .post(
            uri,
            headers: _headers(token: token),
            body: jsonEncode({'barcode': barcode}),
          )
          .timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final model = ScanResultModel.fromJson(data);
        return {'success': true, 'data': model};
      }
      return {'success': false, 'message': data['message'] ?? 'Scan gagal'};
    } catch (e) {
      return {'success': false, 'message': 'Koneksi gagal: $e'};
    }
  }

  // ─── HISTORY ──────────────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> getHistory() async {
    try {
      final token = await _getToken();
      final uri = Uri.parse('${AppConstants.baseUrl}${AppConstants.historyEndpoint}');
      final response = await http
          .get(uri, headers: _headers(token: token))
          .timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final List list = data is List ? data : (data['data'] ?? []);
        final models = list.map((e) => HistoryModel.fromJson(e)).toList();
        return {'success': true, 'data': models};
      }
      return {
        'success': false,
        'message': (data is Map ? data['message'] : null) ?? 'Gagal memuat riwayat',
      };
    } catch (e) {
      return {'success': false, 'message': 'Koneksi gagal: $e'};
    }
  }

  // ─── LOGOUT ───────────────────────────────────────────────────────────────
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
    await prefs.remove(AppConstants.userKey);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppConstants.tokenKey);
    return token != null && token.isNotEmpty;
  }

  static Future<String> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.userKey) ?? '';
  }
}
