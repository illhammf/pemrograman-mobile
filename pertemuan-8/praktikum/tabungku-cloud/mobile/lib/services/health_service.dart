import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class StatusServer {
  final String status;
  final String waktuServer;
  final Duration latensi;

  const StatusServer({
    required this.status,
    required this.waktuServer,
    required this.latensi,
  });
}

Future<StatusServer> cekServer({http.Client? client}) async {
  final klien = client ?? http.Client();
  final stopwatch = Stopwatch()..start();

  try {
    final respons = await klien
        .get(Uri.parse('$apiUrl/health'))
        .timeout(batasWaktu);

    stopwatch.stop();

    if (respons.statusCode != 200) {
      throw Exception('Server membalas kode ${respons.statusCode}');
    }

    final data = jsonDecode(respons.body) as Map<String, dynamic>;

    return StatusServer(
      status: data['status'] as String,
      waktuServer: data['waktu_server'] as String,
      latensi: stopwatch.elapsed,
    );
  } finally {
    if (client == null) {
      klien.close();
    }
  }
}
