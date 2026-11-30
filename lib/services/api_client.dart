import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:myportofolio_mobile/config.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ApiException implements Exception {
  const ApiException(this.statusCode, this.message);
  final int statusCode;
  final String message;

  String get userMessage => switch (statusCode) {
    400 => 'Data tidak valid atau username/password salah (400).',
    401 => 'Sesi tidak valid. Silakan login ulang (401).',
    403 => 'Akun tidak memiliki izin untuk melakukan aksi ini (403).',
    _ => 'Permintaan gagal ($statusCode). Coba lagi.',
  };

  @override
  String toString() => 'ApiException($statusCode)';
}

/// Network operations are separate from widgets and can be tested with MockClient.
class ApiClient {
  ApiClient({http.Client? client, this.baseUrl = apiBaseUrl})
    : _client = client ?? http.Client();
  final http.Client _client;
  final String baseUrl;

  Uri _uri(String path) =>
      Uri.parse('${baseUrl.replaceFirst(RegExp(r"/$"), "")}$path');
  Map<String, String> _headers({String? token}) => {
    'Accept': 'application/json',
    'Content-Type': 'application/json; charset=UTF-8',
    if (token != null) 'Authorization': 'Token $token',
  };

  Future<List<Project>> getProjects() async {
    final response = await _client
        .get(_uri('/api/v1/projects/'), headers: _headers())
        .timeout(const Duration(seconds: 20));
    _ensureSuccess(response);
    return (jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>)
        .map((item) => Project.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Project> createProject(
    Project project, {
    required String token,
  }) async {
    final response = await _client
        .post(
          _uri('/api/v1/projects/'),
          headers: _headers(token: token),
          body: jsonEncode(project.toJson()),
        )
        .timeout(const Duration(seconds: 20));
    _ensureSuccess(response);
    return Project.fromJson(
      jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>,
    );
  }

  Future<List<Experience>> getExperiences() async {
    final response = await _client
        .get(_uri('/api/v1/experience/'), headers: _headers())
        .timeout(const Duration(seconds: 20));

    _ensureSuccess(response);

    return (jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>)
        .map((item) => Experience.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Experience> createExperience(
    Experience experience, {
    required String token,
  }) async {
    final response = await _client
        .post(
          _uri('/api/v1/experience/'),
          headers: _headers(token: token),
          body: jsonEncode(experience.toJson()),
        )
        .timeout(const Duration(seconds: 20));

    _ensureSuccess(response);

    return Experience.fromJson(
      jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>,
    );
  }

  Future<String> obtainToken(String username, String password) async {
    final response = await _client
        .post(
          _uri('/api/v1/auth/token/'),
          headers: _headers(),
          body: jsonEncode({'username': username, 'password': password}),
        )
        .timeout(const Duration(seconds: 20));
    _ensureSuccess(response);
    return (jsonDecode(response.body) as Map<String, dynamic>)['token']
        as String;
  }

  Future<void> logout({required String token}) async {
    final response = await _client
        .post(_uri('/api/v1/auth/logout/'), headers: _headers(token: token))
        .timeout(const Duration(seconds: 20));
    _ensureSuccess(response);
  }

  void _ensureSuccess(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(response.statusCode, response.body);
    }
  }

  void close() => _client.close();
}
