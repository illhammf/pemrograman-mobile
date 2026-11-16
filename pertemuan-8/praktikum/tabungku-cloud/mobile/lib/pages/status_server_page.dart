import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../services/health_service.dart';

class StatusServerPage extends StatefulWidget {
  const StatusServerPage({super.key});

  @override
  State<StatusServerPage> createState() => _StatusServerPageState();
}

class _StatusServerPageState extends State<StatusServerPage> {
  late Future<StatusServer> _future;

  @override
  void initState() {
    super.initState();
    _future = cekServer();
  }

  void _periksaLagi() {
    setState(() {
      _future = cekServer();
    });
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
            final terhubung = snapshot.hasData;
            final sedangMemuat =
                snapshot.connectionState == ConnectionState.waiting;

            final warna = terhubung ? Colors.green : Colors.red;
            final ikon = terhubung
                ? Icons.cloud_done_rounded
                : Icons.cloud_off_rounded;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                Icon(
                  sedangMemuat ? Icons.cloud_sync : ikon,
                  size: 88,
                  color: sedangMemuat ? tema.colorScheme.primary : warna,
                ),
                const SizedBox(height: 16),
                Text(
                  sedangMemuat
                      ? 'Memeriksa server...'
                      : terhubung
                      ? 'Server terhubung'
                      : 'Server tidak terhubung',
                  textAlign: TextAlign.center,
                  style: tema.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: sedangMemuat ? tema.colorScheme.primary : warna,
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
                        SelectableText(apiUrl),
                        const Divider(height: 28),
                        if (sedangMemuat)
                          const Center(child: CircularProgressIndicator())
                        else if (terhubung) ...[
                          const Text(
                            'Status',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(snapshot.data!.status),
                          const SizedBox(height: 16),
                          const Text(
                            'Waktu Server',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(snapshot.data!.waktuServer),
                          const SizedBox(height: 16),
                          const Text(
                            'Latensi',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('${snapshot.data!.latensi.inMilliseconds} ms'),
                        ] else
                          Text(
                            snapshot.error.toString(),
                            style: const TextStyle(color: Colors.red),
                          ),
                      ],
                    ),
                  ),
                ),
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
