import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  final educationJson = {
    'id': 'test-id',
    'institution': 'Universitas Indonesia',
    'level': 'undergraduate',
    'entry_year': 2025,
    'graduation_year': 2029,
    'gpa': '3.85',
    'utbk_score': 700,
    'logo_path': '',
    'experience_anchor': 'test-ui',
    'order': 0,
    'is_current': true,
  };

  const education = Education(
    institution: 'Universitas Indonesia',
    level: 'undergraduate',
    entryYear: 2025,
    graduationYear: 2029,
    experienceAnchor: 'test-ui',
  );

  test('getEducations returns education list without token', () async {
    final client = MockClient((request) async {
      expect(request.method, 'GET');
      expect(request.url.path, '/api/v1/educations/');
      expect(request.headers['Authorization'], isNull);

      return http.Response(jsonEncode([educationJson]), 200);
    });

    final api = ApiClient(client: client);

    final educations = await api.getEducations();

    expect(educations.length, 1);
    expect(educations.first.institution, 'Universitas Indonesia');
    expect(educations.first.entryYear, 2025);
    expect(educations.first.gpa, '3.85');
  });

  test('getEducations returns empty list', () async {
    final client = MockClient((request) async {
      return http.Response('[]', 200);
    });

    final api = ApiClient(client: client);

    final educations = await api.getEducations();

    expect(educations, isEmpty);
  });

  test('createEducation sends token and valid JSON', () async {
    final client = MockClient((request) async {
      expect(request.method, 'POST');
      expect(request.url.path, '/api/v1/educations/');
      expect(request.headers['Authorization'], 'Token test-token');

      final body = jsonDecode(request.body) as Map<String, dynamic>;

      expect(body['institution'], 'Universitas Indonesia');
      expect(body['entry_year'], 2025);
      expect(body['graduation_year'], 2029);
      expect(body.containsKey('id'), isFalse);

      return http.Response(jsonEncode(educationJson), 201);
    });

    final api = ApiClient(client: client);

    final result = await api.createEducation(education, token: 'test-token');

    expect(result.id, 'test-id');
    expect(result.institution, 'Universitas Indonesia');
  });

  test('createEducation throws ApiException on HTTP 401', () async {
    final client = MockClient((request) async {
      return http.Response('{"detail": "Invalid token."}', 401);
    });

    final api = ApiClient(client: client);

    await expectLater(
      api.createEducation(education, token: 'invalid-token'),
      throwsA(
        isA<ApiException>().having(
          (error) => error.statusCode,
          'statusCode',
          401,
        ),
      ),
    );
  });

  test('getEducations throws ApiException on server error', () async {
    final client = MockClient((request) async {
      return http.Response('Server Error', 500);
    });

    final api = ApiClient(client: client);

    await expectLater(
      api.getEducations(),
      throwsA(
        isA<ApiException>().having(
          (error) => error.statusCode,
          'statusCode',
          500,
        ),
      ),
    );
  });
}
