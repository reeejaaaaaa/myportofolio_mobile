import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  test('getProjects returns a list of projects', () async {
    final client = MockClient((request) async {
      expect(request.method, 'GET');
      expect(request.url.path, '/api/v1/projects/');

      return http.Response('''
        [
          {
            "id": "1",
            "title": "My Portfolio",
            "description": "Flutter Project",
            "tech_stack": "Flutter",
            "project_url": "https://example.com",
            "project_image_url": ""
          }
        ]
        ''', 200);
    });

    final api = ApiClient(client: client);

    final projects = await api.getProjects();

    expect(projects.length, 1);
    expect(projects.first.title, 'My Portfolio');
    expect(projects.first.techStack, 'Flutter');
  });

  test('getProjects throws ApiException on failure', () async {
    final client = MockClient((request) async {
      return http.Response('Server Error', 500);
    });

    final api = ApiClient(client: client);

    await expectLater(api.getProjects(), throwsA(isA<ApiException>()));
  });
}
