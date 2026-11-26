import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class HomeSearchField extends StatelessWidget {
  const HomeSearchField({super.key, this.onSubmitted});

  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
      child: TextField(
        onSubmitted: onSubmitted,
        textInputAction: TextInputAction.search,
        style: AppTextStyles.searchInput,
        decoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: AppColors.searchFill,
          hintText: AppStrings.searchHint,
          hintStyle: AppTextStyles.searchHint,
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppColors.textSecondary,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: context.scaled(12),
            vertical: context.scaled(13),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(context.scaled(12)),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
