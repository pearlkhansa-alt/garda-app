import 'package:flutter/foundation.dart';

@immutable
class PosterSiswiOption {
  const PosterSiswiOption({
    required this.id,
    required this.nama,
    required this.kelas,
    required this.kamar,
  });

  final String id;
  final String nama;
  final String kelas;
  final String kamar;

  String get displayLabel => '$nama ($kelas)';

  static const List<PosterSiswiOption> dummyList = [
    PosterSiswiOption(
      id: '1',
      nama: 'Nadine Malca',
      kelas: '11 DKV',
      kamar: 'Khaulah 2.3',
    ),
    PosterSiswiOption(
      id: '2',
      nama: 'Faiha Nabila',
      kelas: '11 RPL',
      kamar: 'Khadijah 2.2',
    ),
    PosterSiswiOption(
      id: '3',
      nama: 'Khansa Azzahra',
      kelas: '10 TKJ',
      kamar: 'Khaulah 1.1',
    ),
  ];

  static const List<String> daftarBulan = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  static const List<String> daftarTahun = ['2025', '2026', '2027'];
}
