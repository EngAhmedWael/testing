import 'package:flutter/painting.dart';

import 'app_colors.dart';

/// Font family comes from the theme (IBM Plex Sans Arabic),
/// so these styles only describe size / weight / color.
abstract final class AppTextStyles {
  static const sectionTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static const seeAll = TextStyle(fontSize: 16, color: AppColors.textSecondary);

  static const filterSelected = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
  static const filterUnselected =
      TextStyle(fontSize: 15, color: AppColors.textMuted);

  static const headerCity = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
  static const logo = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    color: AppColors.primary,
  );
  static const searchHint =
      TextStyle(fontSize: 14, color: AppColors.textSecondary);
  static const searchInput =
      TextStyle(fontSize: 14, color: AppColors.textPrimary);

  static const price = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static const listingTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static const listingSubtitle =
      TextStyle(fontSize: 13, color: AppColors.textSecondary);
  static const stat = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
  static const meta = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );
  static const agentLabel =
      TextStyle(fontSize: 11, color: AppColors.textPrimary);
  static const agentInitials = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w800,
    color: AppColors.favorite,
  );

  static const tag = TextStyle(fontSize: 14, color: AppColors.primary);
  static const badge = TextStyle(fontSize: 12, fontWeight: FontWeight.w600);

  static const bannerTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );
  static const bannerSubtitle =
      TextStyle(fontSize: 13, color: AppColors.white);
  static const bannerButton = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
  );

  static const cityName = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );
  static const cityCount = TextStyle(fontSize: 12, color: AppColors.white);

  static const newsTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static const newsBody =
      TextStyle(fontSize: 12, color: AppColors.textSecondary);

  static const drawerTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
  static const drawerItem =
      TextStyle(fontSize: 16, color: AppColors.textPrimary);
  static const drawerName = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static const drawerCity = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  static const navLabel = TextStyle(fontSize: 12, color: AppColors.navLabel);
  static const badgeCount = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );
}
