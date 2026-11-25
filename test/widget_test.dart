import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/main.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  testWidgets('Tambah proyek meminta login lalu menyimpan proyek di API', (
    tester,
  ) async {
    final requests = <http.Request>[];
    final api = ApiClient(
      client: MockClient((request) async {
        requests.add(request);
        if (request.url.path.endsWith('auth/token/')) {
          return http.Response('{"token":"test-token"}', 200);
        }
        return http.Response(
          jsonEncode({
            'id': 'project-1',
            ...jsonDecode(request.body) as Map<String, dynamic>,
          }),
          201,
        );
      }),
    );
    await tester.pumpWidget(MyApp(apiClient: api));
    expect(find.text('Enzo Susilo'), findsOneWidget);
    await tester.tap(find.text('Tambah Proyek'));
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsNWidgets(2));
    await tester.enterText(find.byType(TextFormField).at(0), 'owner');
    await tester.enterText(find.byType(TextFormField).at(1), 'password');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();
    expect(find.text('Add Project Form'), findsOneWidget);
    final inputs = find.byType(TextFormField);
    for (final entry in [
      'Proyek Flutter',
      'Deskripsi proyek',
      'Flutter, Django',
      'https://example.com',
      '',
    ].asMap().entries) {
      await tester.enterText(inputs.at(entry.key), entry.value);
    }
    await tester.ensureVisible(find.text('Save'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Proyek berhasil ditambahkan!'), findsOneWidget);
    final post = requests.last;
    expect(post.headers['Authorization'], 'Token test-token');
    final payload = jsonDecode(post.body) as Map<String, dynamic>;
    expect(payload['tech_stack'], 'Flutter, Django');
    expect(payload.containsKey('id'), isFalse);
    expect(payload.containsKey('category'), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Daftar publik dapat dibuka dan menampilkan detail tanpa login', (
    tester,
  ) async {
    final api = ApiClient(
      client: MockClient((request) async {
        expect(request.headers.containsKey('Authorization'), isFalse);
        return http.Response(
          jsonEncode([
            {
              'id': '1',
              'title': 'Web Portfolio',
              'description': 'Deskripsi dari Django',
              'tech_stack': 'Django',
              'project_url': 'https://example.com',
              'project_image_url': '',
            },
          ]),
          200,
        );
      }),
    );
    await tester.pumpWidget(MyApp(apiClient: api));
    await tester.tap(find.text('Lihat Proyek'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Web Portfolio'));
    await tester.pumpAndSettle();
    expect(find.text('Deskripsi dari Django'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
