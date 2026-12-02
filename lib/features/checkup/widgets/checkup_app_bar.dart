import 'package:flutter/material.dart';

class CheckupAppBar extends StatelessWidget {
  final String title;
  final String bmiStatusText;
  final bool isIdeal;
  final VoidCallback? onBackTap;

  const CheckupAppBar({
    super.key,
    this.title = 'Cek Bulanan',
    required this.bmiStatusText,
    this.isIdeal = true,
    this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    final badgeBg = isIdeal
        ? const Color(0xFF10B981).withOpacity(0.16)
        : const Color(0xFFF59E0B).withOpacity(0.16);
    final badgeText =
        isIdeal ? const Color(0xFF34D399) : const Color(0xFFFBBF24);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: onBackTap ?? () => Navigator.maybePop(context),
              child: const Padding(
                padding: EdgeInsets.only(right: 12, top: 4, bottom: 4),
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
          ],
        ),

        // Pill Badge Status IMT
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: badgeText.withOpacity(0.25)),
          ),
          child: Text(
            bmiStatusText,
            style: TextStyle(
              color: badgeText,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}