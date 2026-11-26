import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../data/models/listing_type.dart';
import 'listing_labels.dart';

/// الكل | للبيع | للإيجار
class ListingFilterTabs extends StatelessWidget {
  const ListingFilterTabs({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ListingFilter selected;
  final ValueChanged<ListingFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    const filters = ListingFilter.values;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
      child: Row(
        children: [
          for (var i = 0; i < filters.length; i++) ...[
            if (i > 0)
              Container(
                width: 1,
                height: context.scaled(12),
                margin: EdgeInsets.symmetric(horizontal: context.scaled(10)),
                color: AppColors.textMuted,
              ),
            GestureDetector(
              onTap: () => onChanged(filters[i]),
              behavior: HitTestBehavior.opaque,
              child: Text(
                filters[i].label,
                style: filters[i] == selected
                    ? AppTextStyles.filterSelected
                    : AppTextStyles.filterUnselected,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
