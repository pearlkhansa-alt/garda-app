import 'package:flutter/foundation.dart';

@immutable
class SiswiModel {
  const SiswiModel({
    required this.id,
    required this.nama,
    required this.nis,
    required this.kelas,
    required this.kamarAsrama,
    this.hasFoto = false,
    this.fotoUrl,
  });

  final String id;
  final String nama;
  final String nis;
  final String kelas;
  final String kamarAsrama;
  final bool hasFoto;
  final String? fotoUrl;

  bool get isFotoLengkap =>
      hasFoto || (fotoUrl != null && fotoUrl!.trim().isNotEmpty);

  String get labelKamar {
    final trimmed = kamarAsrama.trim();
    if (trimmed.isEmpty) return 'Kamar —';
    if (trimmed.toLowerCase().startsWith('kamar')) return trimmed;
    return 'Kamar $trimmed';
  }

  SiswiModel copyWith({
    String? id,
    String? nama,
    String? nis,
    String? kelas,
    String? kamarAsrama,
    bool? hasFoto,
    String? fotoUrl,
    bool clearFoto = false,
  }) {
    return SiswiModel(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      nis: nis ?? this.nis,
      kelas: kelas ?? this.kelas,
      kamarAsrama: kamarAsrama ?? this.kamarAsrama,
      hasFoto: clearFoto ? false : (hasFoto ?? this.hasFoto),
      fotoUrl: clearFoto ? null : (fotoUrl ?? this.fotoUrl),
    );
  }

  static const List<SiswiModel> dummyList = [
    SiswiModel(
      id: '1',
      nama: 'Nadine Malca',
      nis: '20260101',
      kelas: '11 DKV',
      kamarAsrama: 'Khaulah 2.3',
      hasFoto: true,
    ),
    SiswiModel(
      id: '2',
      nama: 'Faiha Nabila',
      nis: '20260102',
      kelas: '11 RPL',
      kamarAsrama: 'Khadijah 2.2',
      hasFoto: true,
    ),
    SiswiModel(
      id: '3',
      nama: 'Khansa Azzahra',
      nis: '20260103',
      kelas: '10 TKJ',
      kamarAsrama: 'Khaulah 1.1',
      hasFoto: false,
    ),
    SiswiModel(
      id: '4',
      nama: 'Aisyah Rahmawati',
      nis: '20260104',
      kelas: '12 RPL',
      kamarAsrama: 'Khadijah 3.1',
      hasFoto: false,
    ),
  ];
}