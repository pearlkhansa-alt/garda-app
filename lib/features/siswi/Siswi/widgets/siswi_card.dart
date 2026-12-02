import 'package:flutter/material.dart';
import 'package:garda/core/theme/app_theme.dart';
import '../models/siswi_model.dart';
import 'siswi_avatar.dart';

class SiswiCard extends StatelessWidget {
  const SiswiCard({
    super.key,
    required this.siswi,
    required this.onEdit,
    required this.onDelete,
    required this.onUploadFoto,
  });

  final SiswiModel siswi;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onUploadFoto;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.matteCardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(14)),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onEdit,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Row(
                  children: [
                    SiswiAvatar(
                      nama: siswi.nama,
                      fotoUrl: siswi.fotoUrl,
                      hasFoto: siswi.hasFoto,
                      radius: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            siswi.nama,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${siswi.kelas} • ${siswi.labelKamar}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _CircleAction(
                      icon: Icons.edit_outlined,
                      tooltip: 'Edit',
                      onTap: onEdit,
                    ),
                    const SizedBox(width: 8),
                    _CircleAction(
                      icon: Icons.delete_outline_rounded,
                      tooltip: 'Hapus',
                      iconColor: AppColors.statusUnchecked,
                      onTap: onDelete,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Divider(
                    height: 1,
                    color: Colors.white.withAlpha(14),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'NIS ${siswi.nis}',
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.textMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    _StatusFotoBadge(
                      isLengkap: siswi.isFotoLengkap,
                      onUploadTap: onUploadFoto,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusFotoBadge extends StatelessWidget {
  const _StatusFotoBadge({
    required this.isLengkap,
    required this.onUploadTap,
  });

  final bool isLengkap;
  final VoidCallback onUploadTap;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall;

    if (isLengkap) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: AppColors.statusIdeal,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_rounded,
              size: 11,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            'Foto Lengkap',
            style: style?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    }

    return InkWell(
      onTap: onUploadTap,
      borderRadius: BorderRadius.circular(999),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: AppColors.statusWatch,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.priority_high_rounded,
              size: 11,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            'Upload Foto',
            style: style?.copyWith(
              color: AppColors.accentBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.iconColor = Colors.white,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors.background,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 36,
            height: 36,
            child: Icon(icon, size: 17, color: iconColor),
          ),
        ),
      ),
    );
  }
}