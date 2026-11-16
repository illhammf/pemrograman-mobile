import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../services/health_service.dart';
import '../state/pengaturan.dart';

class StatusServerPage extends StatefulWidget {
  final Pengaturan pengaturan;

  const StatusServerPage({
    super.key,
    required this.pengaturan,
  });

  @override
  State<StatusServerPage> createState() => _StatusServerPageState();
}

class _StatusServerPageState extends State<StatusServerPage> {
  late Future<StatusServer> _future;

  @override
  void initState() {
    super.initState();
    _future = cekServer(baseUrl: widget.pengaturan.apiUrl);
  }

  void _periksaLagi() {
    setState(() {
      _future = cekServer(baseUrl: widget.pengaturan.apiUrl);
    });
  }

  Widget _kartuStatus({
    required String judul,
    required String keterangan,
    required bool aktif,
    required IconData ikonAktif,
    required IconData ikonMati,
  }) {
    final warna = aktif ? Colors.green : Colors.red;

    return Card(
      child: ListTile(
        leading: Icon(aktif ? ikonAktif : ikonMati, color: warna, size: 30),
        title: Text(judul, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(keterangan),
        trailing: Icon(aktif ? Icons.check_circle : Icons.error, color: warna),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Status Server',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: FutureBuilder<StatusServer>(
          future: _future,
          builder: (context, snapshot) {
            final sedangMemuat =
                snapshot.connectionState == ConnectionState.waiting;
            final data = snapshot.data;
            final apiError = snapshot.hasError;

            final apiTerhubung = data?.apiTerhubung ?? false;
            final databaseTerhubung = data?.databaseTerhubung ?? false;

            final semuaTerhubung = apiTerhubung && databaseTerhubung;

            final warnaUtama = sedangMemuat
                ? tema.colorScheme.primary
                : semuaTerhubung
                ? Colors.green
                : Colors.red;

            final judul = sedangMemuat
                ? 'Memeriksa server...'
                : apiError
                ? 'Server tidak terhubung'
                : semuaTerhubung
                ? 'Semua layanan terhubung'
                : 'Database bermasalah';

            return ListView(
              children: [
                const SizedBox(height: 24),
                Icon(
                  sedangMemuat
                      ? Icons.cloud_sync
                      : semuaTerhubung
                      ? Icons.cloud_done_rounded
                      : Icons.cloud_off_rounded,
                  size: 88,
                  color: warnaUtama,
                ),
                const SizedBox(height: 16),
                Text(
                  judul,
                  textAlign: TextAlign.center,
                  style: tema.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: warnaUtama,
                  ),
                ),
                const SizedBox(height: 28),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Alamat API',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        SelectableText(widget.pengaturan.apiUrl),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (sedangMemuat)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (apiError)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        snapshot.error.toString(),
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  )
                else ...[
                  _kartuStatus(
                    judul: 'API Server',
                    keterangan:
                        'FastAPI ${data!.apiTerhubung ? "terhubung" : "tidak terhubung"}',
                    aktif: apiTerhubung,
                    ikonAktif: Icons.cloud_done,
                    ikonMati: Icons.cloud_off,
                  ),
                  const SizedBox(height: 12),
                  _kartuStatus(
                    judul: 'Database MySQL',
                    keterangan: databaseTerhubung
                        ? 'MySQL ${data.versiMySQL ?? ""}'
                        : 'Database tidak dapat diakses',
                    aktif: databaseTerhubung,
                    ikonAktif: Icons.storage,
                    ikonMati: Icons.storage_outlined,
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Waktu Server',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(data.waktuServer),
                          const SizedBox(height: 16),
                          const Text(
                            'Latensi',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('${data.latensi.inMilliseconds} ms'),
                          if (data.detailDatabase != null) ...[
                            const Divider(height: 28),
                            const Text(
                              'Detail Database',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                            const SizedBox(height: 6),
                            SelectableText(data.detailDatabase!),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: sedangMemuat ? null : _periksaLagi,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Periksa Lagi'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
