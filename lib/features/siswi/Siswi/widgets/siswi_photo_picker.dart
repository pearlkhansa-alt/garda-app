import 'package:flutter/material.dart';
import 'package:garda/core/theme/app_theme.dart';
import 'siswi_avatar.dart';

class SiswiPhotoPicker extends StatelessWidget {
  const SiswiPhotoPicker({
    super.key,
    required this.nama,
    required this.hasFoto,
    required this.onFotoChanged,
  });

  final String nama;
  final bool hasFoto;
  final ValueChanged<bool> onFotoChanged;

  static Future<void> showSheet(
    BuildContext context, {
    required bool hasFoto,
    required ValueChanged<bool> onFotoChanged,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const CircleAvatar(
                radius: 18,
                backgroundColor: Color(0xFF262626),
                child: Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              title: const Text('Ambil dari Kamera'),
              onTap: () {
                Navigator.pop(sheetContext);
                onFotoChanged(true);
              },
            ),
            ListTile(
              leading: const CircleAvatar(
                radius: 18,
                backgroundColor: Color(0xFF262626),
                child: Icon(
                  Icons.photo_library_outlined,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              title: const Text('Pilih dari Galeri'),
              onTap: () {
                Navigator.pop(sheetContext);
                onFotoChanged(true);
              },
            ),
            if (hasFoto)
              ListTile(
                leading: CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.statusUnchecked.withAlpha(32),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.statusUnchecked,
                    size: 18,
                  ),
                ),
                title: const Text(
                  'Hapus Foto',
                  style: TextStyle(color: AppColors.statusUnchecked),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  onFotoChanged(false);
                },
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: () => showSheet(
        context,
        hasFoto: hasFoto,
        onFotoChanged: onFotoChanged,
      ),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: AppColors.matteCardGradient,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withAlpha(14)),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                SiswiAvatar(
                  nama: nama.trim().isEmpty ? 'S' : nama,
                  hasFoto: hasFoto,
                  radius: 30,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: hasFoto
                          ? AppColors.statusIdeal
                          : AppColors.primaryBlue,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.background,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      hasFoto ? Icons.check_rounded : Icons.camera_alt_rounded,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hasFoto ? 'Foto Profil Terpilih' : 'Upload Foto Siswi',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    hasFoto
                        ? 'Ketuk untuk ganti atau hapus foto'
                        : 'Ambil dari kamera atau galeri',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.north_east_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}