import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../data/models/promo_banner_model.dart';
import '../../../shared/widgets/app_network_image.dart';

class PromoBannerSlide extends StatelessWidget {
  const PromoBannerSlide({super.key, required this.banner, this.onButtonTap});

  final PromoBannerModel banner;
  final VoidCallback? onButtonTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        AppNetworkImage(url: banner.imageUrl),
        const ColoredBox(color: AppColors.overlay),
        Center(
          child: Padding(
            // Keeps the text clear of the arrow buttons.
            padding: EdgeInsets.symmetric(horizontal: context.scaled(56)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  banner.title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bannerTitle,
                ),
                SizedBox(height: context.scaled(4)),
                Text(
                  banner.subtitle,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bannerSubtitle,
                ),
                SizedBox(height: context.scaled(10)),
                GestureDetector(
                  onTap: onButtonTap,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.scaled(24),
                      vertical: context.scaled(6),
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(context.scaled(6)),
                    ),
                    child: Text(
                      banner.buttonLabel,
                      style: AppTextStyles.bannerButton,
                    ),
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
