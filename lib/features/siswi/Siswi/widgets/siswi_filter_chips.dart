import 'package:flutter/material.dart';
import 'package:garda/core/theme/app_theme.dart';

class SiswiFilterChips extends StatelessWidget {
  const SiswiFilterChips({
    super.key,
    required this.kelasOptions,
    required this.selectedKelas,
    required this.totalCount,
    required this.onSelected,
  });

  final List<String> kelasOptions;
  final String selectedKelas;
  final int totalCount;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: kelasOptions.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final kelas = kelasOptions[index];
          final isSelected = selectedKelas == kelas;
          final label = kelas == 'Semua' ? 'Semua ($totalCount)' : kelas;

          return InkWell(
            onTap: () => onSelected(kelas),
            borderRadius: BorderRadius.circular(12),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryBlue
                    : AppColors.surfaceInput,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryBlue
                      : Colors.white.withAlpha(14),
                ),
              ),
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: isSelected
                          ? Colors.white
                          : AppColors.textSecondary,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
              ),
            ),
          );
        },
      ),
    );
  }
}