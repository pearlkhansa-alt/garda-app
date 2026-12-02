import 'package:flutter/material.dart';

class BentoStatCard extends StatelessWidget {
  final String title;
  final String value;
  final Widget icon;
  final bool isPrimaryBlue;
  final VoidCallback? onTap;

  const BentoStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.isPrimaryBlue = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: isPrimaryBlue ? const Color(0xFF1759E6) : null,
          gradient: isPrimaryBlue
              ? null
              : const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF333333),
                    Color(0xFF141414),
                  ],
                ),
          border: Border.all(
            color: Colors.white.withOpacity(isPrimaryBlue ? 0.14 : 0.06),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Baris Atas: Ilustrasi 3D Kiri Atas + Tombol Panah Bulat Besar Kanan Atas
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 44, height: 44, child: icon),
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isPrimaryBlue
                        ? const Color(0xFFF8FAFC)
                        : const Color(0xFF0C0D10),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.north_east_rounded,
                    size: 18,
                    color: isPrimaryBlue
                        ? const Color(0xFF0F172A)
                        : const Color(0xFFE4E4E7),
                  ),
                ),
              ],
            ),

            // Baris Bawah: Label & Angka Utama Tebal
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isPrimaryBlue
                        ? Colors.white.withOpacity(0.88)
                        : const Color(0xFFA1A1AA),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.6,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}