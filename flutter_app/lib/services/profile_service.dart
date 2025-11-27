import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';

class ProfileService {
  Future<Map<String, dynamic>?> getMine(String token) async {
    final url = Uri.parse('${AppConstants.apiBaseUrl}/api/profile');
    final r = await http.get(url, headers: {'Authorization': 'Bearer $token'});
    final data = jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>;
    if (r.statusCode == 200) return data['data'] as Map<String, dynamic>?;
    throw Exception(data['message'] ?? 'Lỗi tải hồ sơ');
  }

  Future<void> upsertMine(String token, Map<String, dynamic> body) async {
    final url = Uri.parse('${AppConstants.apiBaseUrl}/api/profile');
    final r = await http.patch(url,
        headers: {'Authorization': 'Bearer $token', 'Content-Type': 'application/json'},
        body: jsonEncode(body));
    if (r.statusCode >= 200 && r.statusCode < 300) return;
    final data = jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>;
    throw Exception(data['message'] ?? 'Lỗi lưu hồ sơ');
  }
}

