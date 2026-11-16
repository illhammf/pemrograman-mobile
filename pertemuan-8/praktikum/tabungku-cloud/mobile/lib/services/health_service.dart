import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class StatusServer {
  final bool apiTerhubung;
  final bool databaseTerhubung;
  final String status;
  final String waktuServer;
  final String? versiMySQL;
  final String? detailDatabase;
  final Duration latensi;

  const StatusServer({
    required this.apiTerhubung,
    required this.databaseTerhubung,
    required this.status,
    required this.waktuServer,
    required this.latensi,
    this.versiMySQL,
    this.detailDatabase,
  });
}

Future<StatusServer> cekServer({
  http.Client? client,
  String? baseUrl,
}) async {
  final klien = client ?? http.Client();
  final stopwatch = Stopwatch()..start();
  final alamatApi = (baseUrl ?? defaultApiUrl).replaceFirst(
    RegExp(r'/+$'),
    '',
  );

  try {
    final respons = await klien
        .get(Uri.parse('$alamatApi/health'))
        .timeout(batasWaktu);

    stopwatch.stop();

    final data = jsonDecode(respons.body) as Map<String, dynamic>;

    if (respons.statusCode == 200) {
      return StatusServer(
        apiTerhubung: true,
        databaseTerhubung: data['database'] == 'connected',
        status: data['status'] as String,
        waktuServer: data['waktu_server'] as String,
        versiMySQL: data['mysql_version'] as String?,
        latensi: stopwatch.elapsed,
      );
    }

    if (respons.statusCode == 503) {
      final detail = data['detail'] as Map<String, dynamic>;

      return StatusServer(
        apiTerhubung: true,
        databaseTerhubung: false,
        status: detail['status'] as String? ?? 'error',
        waktuServer: detail['waktu_server'] as String? ?? '-',
        detailDatabase: detail['detail'] as String?,
        latensi: stopwatch.elapsed,
      );
    }

    throw Exception('Server membalas kode ${respons.statusCode}');
  } finally {
    if (client == null) {
      klien.close();
    }
  }
}
