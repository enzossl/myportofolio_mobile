import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';

void main() {
  test('Model accepts a null image and excludes server UUID from POST', () {
    final project = Project.fromJson({
      'id': 'uuid',
      'title': 'Judul',
      'description': 'Isi',
      'tech_stack': 'Django',
      'project_url': '',
      'project_image_url': null,
    });
    expect(project.projectImageUrl, '');
    expect(project.toJson().containsKey('id'), isFalse);
    expect(project.toJson()['tech_stack'], 'Django');
  });

  test('Logout uses the token and accepts an empty 204 response', () async {
    final api = ApiClient(
      client: MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, '/api/v1/auth/logout/');
        expect(request.headers['Authorization'], 'Token abc');
        return http.Response('', 204);
      }),
    );
    await api.logout(token: 'abc');
    api.close();
  });

  test(
    'Failed logout still clears local authentication and notifies UI',
    () async {
      final api = ApiClient(
        client: MockClient(
          (_) async =>
              http.Response(jsonEncode({'detail': 'Invalid token'}), 401),
        ),
      );
      final auth = AuthState(api, initialToken: 'old-token');
      var notified = false;
      auth.addListener(() => notified = true);
      await expectLater(auth.logout(), throwsA(isA<ApiException>()));
      expect(auth.isLoggedIn, isFalse);
      expect(notified, isTrue);
      auth.dispose();
      api.close();
    },
  );
}
