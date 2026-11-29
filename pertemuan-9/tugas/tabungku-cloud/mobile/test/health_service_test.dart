import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tabungku/services/health_service.dart';

void main() {
  group('Pengujian Health Service', () {
    test('API dan database terhubung', () async {
      final client = MockClient((request) async {
        return http.Response('''
          {
            "status": "ok",
            "waktu_server": "2026-11-16T15:30:00",
            "database": "connected",
            "mysql_version": "8.4.13"
          }
          ''', 200);
      });

      final hasil = await cekServer(client: client);

      expect(hasil.apiTerhubung, isTrue);
      expect(hasil.databaseTerhubung, isTrue);
      expect(hasil.status, 'ok');
      expect(hasil.versiMySQL, '8.4.13');
    });

    test('API hidup tetapi database bermasalah', () async {
      final client = MockClient((request) async {
        return http.Response('''
          {
            "detail": {
              "status": "error",
              "waktu_server": "2026-11-16T15:30:00",
              "database": "error",
              "detail": "Database tidak dapat diakses"
            }
          }
          ''', 503);
      });

      final hasil = await cekServer(client: client);

      expect(hasil.apiTerhubung, isTrue);
      expect(hasil.databaseTerhubung, isFalse);
      expect(hasil.status, 'error');
      expect(hasil.detailDatabase, 'Database tidak dapat diakses');
    });

    test('Server memberikan respons selain 200 dan 503', () async {
      final client = MockClient((request) async {
        return http.Response('Not Found', 404);
      });

      expect(() => cekServer(client: client), throwsA(isA<Exception>()));
    });
  });
}
