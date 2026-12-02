import 'package:flutter/material.dart';

class HealthOverviewCard extends StatelessWidget {
  final int idealCount;
  final int watchCount;
  final int uncheckedCount;

  const HealthOverviewCard({
    super.key,
    this.idealCount = 131,
    this.watchCount = 11,
    this.uncheckedCount = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Ringkasan Kesehatan',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF333333), Color(0xFF141414)],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: _OverviewItem(
                    badgeColor: const Color(0xFF22C55E),
                    icon: Icons.check_rounded,
                    label: 'Ideal',
                    count: '$idealCount',
                  ),
                ),
                VerticalDivider(
                  color: Colors.white.withOpacity(0.08),
                  thickness: 1,
                  width: 16,
                ),
                Expanded(
                  child: _OverviewItem(
                    badgeColor: const Color(0xFFF59E0B),
                    icon: Icons.priority_high_rounded,
                    label: 'Pantau',
                    count: '$watchCount',
                  ),
                ),
                VerticalDivider(
                  color: Colors.white.withOpacity(0.08),
                  thickness: 1,
                  width: 16,
                ),
                Expanded(
                  child: _OverviewItem(
                    badgeColor: const Color(0xFFEF4444),
                    icon: Icons.close_rounded,
                    label: 'Belum Cek',
                    count: '$uncheckedCount',
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _OverviewItem extends StatelessWidget {
  final Color badgeColor;
  final IconData icon;
  final String label;
  final String count;

  const _OverviewItem({
    required this.badgeColor,
    required this.icon,
    required this.label,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: badgeColor,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Icon(icon, size: 11, color: Colors.white),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFFA1A1AA),
                  fontSize: 10,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                count,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}