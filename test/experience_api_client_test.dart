import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  const experience = Experience(
    title: 'Software Engineering Intern',
    description: 'Mengembangkan aplikasi web.',
    category: 'internship',
  );

  final responseData = <String, dynamic>{
    'id': '123e4567-e89b-12d3-a456-426614174000',
    'title': experience.title,
    'description': experience.description,
    'category': experience.category,
    'thumbnail': '',
    'category_display': 'Internship',
    'started_at': '2026-11-30T10:00:00Z',
    'ended_at': null,
    'is_ongoing': true,
    'star_count': 0,
    'is_starred': false,
    'starred_by_names': '',
  };

  group('Experience JSON serialization', () {
    test('decodes API response correctly', () {
      final result = Experience.fromJson(responseData);

      expect(result.id, responseData['id']);
      expect(result.title, experience.title);
      expect(result.categoryDisplay, 'Internship');
      expect(result.startedAt, isNotNull);
      expect(result.endedAt, isNull);
      expect(result.isOngoing, isTrue);
      expect(result.starCount, 0);
    });

    test('uses default value for nullable thumbnail', () {
      final result = Experience.fromJson({...responseData, 'thumbnail': null});

      expect(result.thumbnail, '');
    });

    test('excludes read-only fields from POST payload', () {
      final result = Experience.fromJson(responseData);
      final json = result.toJson();

      expect(json, {
        'title': experience.title,
        'description': experience.description,
        'category': experience.category,
        'thumbnail': '',
      });
    });
  });

  group('Experience ApiClient', () {
    test('GET retrieves experiences without authentication', () async {
      final client = ApiClient(
        baseUrl: 'http://localhost:8000',
        client: MockClient((request) async {
          expect(request.method, 'GET');
          expect(request.url.path, '/api/v1/experience/');
          expect(request.headers['authorization'], isNull);

          return http.Response(
            jsonEncode([responseData]),
            200,
            headers: {'content-type': 'application/json'},
          );
        }),
      );

      final results = await client.getExperiences();

      expect(results, hasLength(1));
      expect(results.first.title, experience.title);
      expect(results.first.categoryDisplay, 'Internship');
    });

    test('GET handles an empty list', () async {
      final client = ApiClient(
        client: MockClient((request) async {
          return http.Response('[]', 200);
        }),
      );

      final results = await client.getExperiences();

      expect(results, isEmpty);
    });

    test('POST sends token and correct JSON payload', () async {
      final client = ApiClient(
        client: MockClient((request) async {
          expect(request.method, 'POST');
          expect(request.url.path, '/api/v1/experience/');
          expect(request.headers['authorization'], 'Token test-token');

          expect(request.headers['content-type'], contains('application/json'));

          expect(jsonDecode(request.body), experience.toJson());

          return http.Response(jsonEncode(responseData), 201);
        }),
      );

      final result = await client.createExperience(
        experience,
        token: 'test-token',
      );

      expect(result.id, responseData['id']);
      expect(result.title, experience.title);
    });

    test('POST throws ApiException for invalid token', () async {
      final client = ApiClient(
        client: MockClient((request) async {
          return http.Response('{"detail":"Invalid token."}', 401);
        }),
      );

      await expectLater(
        client.createExperience(experience, token: 'invalid-token'),
        throwsA(
          isA<ApiException>().having(
            (error) => error.statusCode,
            'statusCode',
            401,
          ),
        ),
      );
    });

    test('POST throws ApiException when permission is denied', () async {
      final client = ApiClient(
        client: MockClient((request) async {
          return http.Response('{"detail":"Permission denied."}', 403);
        }),
      );

      await expectLater(
        client.createExperience(experience, token: 'user-token'),
        throwsA(
          isA<ApiException>().having(
            (error) => error.statusCode,
            'statusCode',
            403,
          ),
        ),
      );
    });

    test('GET throws ApiException on server error', () async {
      final client = ApiClient(
        client: MockClient((request) async {
          return http.Response('{"detail":"Internal server error."}', 500);
        }),
      );

      await expectLater(
        client.getExperiences(),
        throwsA(
          isA<ApiException>().having(
            (error) => error.statusCode,
            'statusCode',
            500,
          ),
        ),
      );
    });
  });
}
