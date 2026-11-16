import 'package:flutter_test/flutter_test.dart';
import 'package:tabungku/utils/format.dart';

void main() {
  group('Pengujian formatRupiah', () {
    test('Menampilkan nominal dengan format Rupiah', () {
      expect(formatRupiah(1000000), 'Rp 1.000.000');
    });

    test('Menampilkan nominal nol', () {
      expect(formatRupiah(0), 'Rp 0');
    });

    test('Menampilkan nominal negatif', () {
      expect(formatRupiah(-5000), '- Rp 5.000');
    });
  });

  group('Pengujian formatTanggal', () {
    test('Menampilkan tanggal dengan nama bulan Indonesia', () {
      expect(formatTanggal(DateTime(2026, 11, 16)), '16 November 2026');
    });
  });

  group('Pengujian tanggalDatabase', () {
    test('Mengubah tanggal menjadi format YYYY-MM-DD', () {
      expect(tanggalDatabase(DateTime(2026, 11, 16)), '2026-11-16');
    });
  });
}
