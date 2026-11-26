import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/formatters.dart';

/// 🛏 10   🛁 5   ⛶ 8,725sqft
class PropertyStatsRow extends StatelessWidget {
  const PropertyStatsRow({
    super.key,
    required this.bedrooms,
    required this.bathrooms,
    required this.areaSqft,
  });

  final int bedrooms;
  final int bathrooms;
  final double areaSqft;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: context.scaled(10),
      runSpacing: context.scaled(4),
      children: [
        _Stat(icon: Icons.bed_outlined, value: '$bedrooms'),
        _Stat(icon: Icons.bathtub_outlined, value: '$bathrooms'),
        _Stat(icon: Icons.crop_free_rounded, value: Formatters.area(areaSqft)),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: context.scaled(18), color: AppColors.textPrimary),
        SizedBox(width: context.scaled(4)),
        Text(value, style: AppTextStyles.stat),
      ],
    );
  }
}
