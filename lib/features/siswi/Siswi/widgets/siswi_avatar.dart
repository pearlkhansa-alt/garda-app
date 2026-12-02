import 'package:flutter/material.dart';
import 'package:garda/core/theme/app_theme.dart';

class SiswiAvatar extends StatelessWidget {
  const SiswiAvatar({
    super.key,
    required this.nama,
    this.fotoUrl,
    this.hasFoto = false,
    this.radius = 25,
  });

  final String nama;
  final String? fotoUrl;
  final bool hasFoto;
  final double radius;

  static const List<Color> _palette = [
    AppColors.accentBlue,
    AppColors.statusIdeal,
    AppColors.statusWatch,
    Color(0xFFA855F7),
    Color(0xFF06B6D4),
  ];

  String _getInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'S';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  Color _accentForName(String name) {
    if (name.trim().isEmpty) return AppColors.accentBlue;
    final hash = name.codeUnits.fold<int>(0, (acc, c) => acc + c);
    return _palette[hash % _palette.length];
  }

  @override
  Widget build(BuildContext context) {
    final accent = _accentForName(nama);

    return Container(
      padding: const EdgeInsets.all(1.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: hasFoto ? AppColors.accentBlue : accent.withAlpha(120),
        ),
      ),
      child: CircleAvatar(
        radius: radius,
        backgroundColor:
            hasFoto ? AppColors.primaryBlue.withAlpha(55) : accent.withAlpha(40),
        child: Text(
          _getInitials(nama),
          style: TextStyle(
            color: hasFoto ? Colors.white : accent,
            fontWeight: FontWeight.w700,
            fontSize: radius * 0.62,
          ),
        ),
      ),
    );
  }
}