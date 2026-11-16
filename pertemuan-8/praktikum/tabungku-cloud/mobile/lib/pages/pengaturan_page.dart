
import 'package:flutter/material.dart';

import '../state/pengaturan.dart';
import '../utils/format.dart';

class PengaturanPage extends StatelessWidget {
  final Pengaturan pengaturan;

  const PengaturanPage({
    super.key,
    required this.pengaturan,
  });

  Future<void> _dialogApi(BuildContext context) async {
    final alamatBaru = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return _DialogApi(
          alamatAwal: pengaturan.apiUrl,
        );
      },
    );

    if (alamatBaru == null || !context.mounted) return;

    final berhasil = await pengaturan.ubahApiUrl(alamatBaru);

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          berhasil
              ? 'URL API berhasil disimpan.'
              : 'Gagal menyimpan URL API.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pengaturan,
      builder: (context, _) {
        final tema = Theme.of(context);

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Pengaturan Tampilan',
              style: tema.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Card(
              child: SwitchListTile(
                secondary: Icon(
                  pengaturan.mode == ThemeMode.dark
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),
                title: const Text('Mode gelap'),
                subtitle: Text(
                  pengaturan.mode == ThemeMode.dark
                      ? 'Tema gelap aktif'
                      : 'Tema terang aktif',
                ),
                value: pengaturan.mode == ThemeMode.dark,
                onChanged: pengaturan.ubahMode,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Warna Tema',
              style: tema.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Wrap(
                  spacing: 14,
                  runSpacing: 14,
                  children: [
                    for (int i = 0;
                        i < pilihanWarnaTema.length;
                        i++)
                      Semantics(
                        label: 'Pilih warna tema ${i + 1}',
                        button: true,
                        child: InkWell(
                          onTap: () => pengaturan.ubahWarna(i),
                          customBorder: const CircleBorder(),
                          child: CircleAvatar(
                            radius: 25,
                            backgroundColor: pilihanWarnaTema[i],
                            child: pengaturan.indeksWarna == i
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Target Tabungan Harian',
              style: tema.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formatRupiah(pengaturan.targetTabungan),
                      style: tema.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: tema.colorScheme.primary,
                      ),
                    ),
                    Slider(
                      min: 0,
                      max: 200000,
                      divisions: 40,
                      label: formatRupiah(
                        pengaturan.targetTabungan,
                      ),
                      value: pengaturan.targetTabungan
                          .clamp(0, 200000)
                          .toDouble(),
                      onChanged: (nilai) {
                        pengaturan.ubahTarget(
                          nilai.round() ~/ 5000 * 5000,
                        );
                      },
                    ),
                    const Text(
                      'Geser untuk mengatur target dalam kelipatan Rp5.000.',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.link),
                title: const Text('Alamat API'),
                subtitle: Text(
                  pengaturan.apiUrl,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.edit_outlined),
                onTap: () => _dialogApi(context),
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: ListTile(
                leading: const Icon(Icons.cloud_outlined),
                title: const Text('Status Server'),
                subtitle: const Text(
                  'Periksa koneksi aplikasi dengan backend TabungKu Cloud.',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pushNamed(context, '/status');
                },
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: const ListTile(
                leading: Icon(Icons.save_outlined),
                title: Text('Pengaturan tersimpan otomatis'),
                subtitle: Text(
                  'Tema, warna, target, dan URL API disimpan secara lokal.',
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// Dialog URL API dengan lifecycle controller sendiri.
class _DialogApi extends StatefulWidget {
  final String alamatAwal;

  const _DialogApi({
    required this.alamatAwal,
  });

  @override
  State<_DialogApi> createState() => _DialogApiState();
}

class _DialogApiState extends State<_DialogApi> {
  late final TextEditingController _controller;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.alamatAwal,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.pop(
      context,
      _controller.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Pengaturan URL API'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          keyboardType: TextInputType.url,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Alamat API',
            hintText: 'http://127.0.0.1:8000',
            border: OutlineInputBorder(),
            helperText: 'Gunakan alamat server beserta port.',
          ),
          validator: (nilai) {
            if (nilai == null || nilai.trim().isEmpty) {
              return 'Alamat API wajib diisi.';
            }

            if (!Pengaturan.validasiApiUrl(nilai)) {
              return 'Masukkan URL HTTP atau HTTPS yang valid.';
            }

            return null;
          },
          onFieldSubmitted: (_) => _simpan(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: _simpan,
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
