import 'package:flutter/material.dart';
import 'package:garda/core/theme/app_theme.dart';

class SiswiFormFields extends StatelessWidget {
  const SiswiFormFields({
    super.key,
    required this.namaController,
    required this.nisController,
    required this.kelasController,
    required this.kamarController,
  });

  final TextEditingController namaController;
  final TextEditingController nisController;
  final TextEditingController kelasController;
  final TextEditingController kamarController;

  InputDecoration _circleIconDecoration({
    required String hintText,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 8, right: 12),
        child: Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: Color(0xFF262626),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 17, color: Colors.white),
        ),
      ),
      prefixIconConstraints: const BoxConstraints(minWidth: 56, minHeight: 36),
      filled: true,
      fillColor: AppColors.surfaceInput,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: BorderSide(color: Colors.white.withAlpha(14)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: BorderSide(color: Colors.white.withAlpha(14)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(999),
        borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppColors.matteCardGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withAlpha(14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _FieldLabel('Nama Lengkap Siswi *'),
          const SizedBox(height: 8),
          TextField(
            controller: namaController,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14.5,
            ),
            decoration: _circleIconDecoration(
              hintText: 'Contoh: Nadine Malca',
              icon: Icons.person_outline_rounded,
            ),
          ),
          const SizedBox(height: 16),

          const _FieldLabel('Nomor Induk Siswa (NIS) *'),
          const SizedBox(height: 8),
          TextField(
            controller: nisController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14.5,
            ),
            decoration: _circleIconDecoration(
              hintText: 'Contoh: 20260101',
              icon: Icons.badge_outlined,
            ),
          ),
          const SizedBox(height: 16),

          const _FieldLabel('Kelas *'),
          const SizedBox(height: 8),
          TextField(
            controller: kelasController,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.next,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14.5,
            ),
            decoration: _circleIconDecoration(
              hintText: 'Contoh: 11 DKV',
              icon: Icons.school_outlined,
            ),
          ),
          const SizedBox(height: 16),

          const _FieldLabel('Kamar Asrama *'),
          const SizedBox(height: 8),
          TextField(
            controller: kamarController,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14.5,
            ),
            decoration: _circleIconDecoration(
              hintText: 'Contoh: Khaulah 2.3',
              icon: Icons.meeting_room_outlined,
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
    );
  }
}