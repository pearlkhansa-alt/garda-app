import 'package:flutter/material.dart';
import 'package:garda/core/theme/app_theme.dart';

class SiswiBentoSummary extends StatelessWidget {
  const SiswiBentoSummary({
    super.key,
    required this.totalSiswi,
    required this.belumFotoCount,
    required this.filterBelumFotoAktif,
    required this.onTotalTap,
    required this.onBelumFotoTap,
  });

  final int totalSiswi;
  final int belumFotoCount;
  final bool filterBelumFotoAktif;
  final VoidCallback onTotalTap;
  final VoidCallback onBelumFotoTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        // Kartu Kiri: Biru + Lingkaran Putih panah
        Expanded(
          child: InkWell(
            onTap: onTotalTap,
            borderRadius: BorderRadius.circular(24),
            child: Container(
              height: 146,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF2C6DF2), AppColors.primaryBlue],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha(36),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.groups_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.north_east_rounded,
                          color: AppColors.background,
                          size: 19,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Siswi',
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white.withAlpha(215),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$totalSiswi',
                        style: textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Kartu Kanan: Matte 333333 -> 141414 + Lingkaran Hitam panah
        Expanded(
          child: InkWell(
            onTap: onBelumFotoTap,
            borderRadius: BorderRadius.circular(24),
            child: Container(
              height: 146,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppColors.matteCardGradient,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: filterBelumFotoAktif
                      ? AppColors.primaryBlue
                      : Colors.white.withAlpha(14),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Color(0xFF262626),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.photo_camera_outlined,
                          color: Colors.white,
                          size: 19,
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: filterBelumFotoAktif
                              ? AppColors.primaryBlue
                              : AppColors.background,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.north_east_rounded,
                          color: Colors.white,
                          size: 19,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        filterBelumFotoAktif
                            ? 'Belum Foto (Aktif)'
                            : 'Belum Foto',
                        style: textTheme.bodySmall?.copyWith(
                          color: filterBelumFotoAktif
                              ? AppColors.accentBlue
                              : AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$belumFotoCount',
                        style: textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}