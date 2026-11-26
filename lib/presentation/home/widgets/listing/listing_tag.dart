import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_text_styles.dart';

/// "للبيع" / "للإيجار" label that sits on the edge of a card image.
class ListingTag extends StatelessWidget {
  const ListingTag({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.borderRadius,
  });

  final String label;
  final Color backgroundColor;
  final BorderRadiusGeometry borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.scaled(28),
        vertical: context.scaled(8),
      ),
      decoration: BoxDecoration(color: backgroundColor, borderRadius: borderRadius),
      child: Text(label, style: AppTextStyles.tag),
    );
  }
}
