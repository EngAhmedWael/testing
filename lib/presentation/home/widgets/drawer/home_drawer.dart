import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_network_image.dart';
import '../../cubit/home_cubit.dart';
import '../../cubit/home_state.dart';

/// Every row the drawer can navigate to. The screen decides what each one does.
enum DrawerDestination {
  profile,
  favorites,
  notifications,
  chats,
  addProperty,
  packages,
  latestProjects,
  helpCenter,
  customerService,
  joinUs,
  logout,
}

/// Minimal user info shown at the top of the drawer.
class DrawerProfile {
  const DrawerProfile({required this.name, this.avatarUrl});

  final String name;
  final String? avatarUrl;
}

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({
    super.key,
    required this.profile,
    this.onSelected,
    this.onCountryTap,
  });

  final DrawerProfile profile;
  final ValueChanged<DrawerDestination>? onSelected;
  final VoidCallback? onCountryTap;

  void _select(BuildContext context, DrawerDestination destination) {
    Navigator.of(context).pop(); // close the drawer first
    onSelected?.call(destination);
  }

  @override
  Widget build(BuildContext context) {
    final width = math.min(context.scaled(295), context.screenWidth * 0.85);
    final itemGap = SizedBox(height: context.scaled(15));

    return Drawer(
      width: width,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(),
      child: SafeArea(
        child: Column(
          children: [
            _DrawerHeader(
              onClose: () => Navigator.of(context).pop(),
              onCountryTap: onCountryTap,
            ),
            const Divider(height: 1, thickness: 1, color: AppColors.border),
            Expanded(
              child: BlocBuilder<HomeCubit, HomeState>(
                buildWhen: (p, c) =>
                    p.selectedCity != c.selectedCity ||
                    p.unreadChats != c.unreadChats ||
                    p.unreadNotifications != c.unreadNotifications,
                builder: (context, state) {
                  return ListView(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.scaled(15),
                      vertical: context.scaled(20),
                    ),
                    children: [
                      _ProfileRow(
                        profile: profile,
                        city: state.selectedCity,
                        onTap: () =>
                            _select(context, DrawerDestination.profile),
                      ),
                      SizedBox(height: context.scaled(24)),
                      _DrawerItem(
                        icon: Icons.favorite_rounded,
                        label: AppStrings.drawerFavorites,
                        onTap: () =>
                            _select(context, DrawerDestination.favorites),
                      ),
                      itemGap,
                      _DrawerItem(
                        icon: Icons.notifications_rounded,
                        label: AppStrings.drawerNotifications,
                        badge: state.unreadNotifications,
                        onTap: () =>
                            _select(context, DrawerDestination.notifications),
                      ),
                      itemGap,
                      _DrawerItem(
                        icon: Icons.forum_rounded,
                        label: AppStrings.drawerChats,
                        badge: state.unreadChats,
                        onTap: () => _select(context, DrawerDestination.chats),
                      ),
                      itemGap,
                      _DrawerItem(
                        icon: Icons.add_business_rounded,
                        label: AppStrings.drawerAddProperty,
                        onTap: () =>
                            _select(context, DrawerDestination.addProperty),
                      ),
                      itemGap,
                      _DrawerItem(
                        icon: Icons.workspace_premium_rounded,
                        label: AppStrings.drawerPackages,
                        onTap: () =>
                            _select(context, DrawerDestination.packages),
                      ),
                      itemGap,
                      _DrawerItem(
                        icon: Icons.apartment_rounded,
                        label: AppStrings.drawerLatestProjects,
                        onTap: () =>
                            _select(context, DrawerDestination.latestProjects),
                      ),
                      itemGap,
                      _DrawerItem(
                        icon: Icons.contact_support_rounded,
                        label: AppStrings.drawerHelpCenter,
                        onTap: () =>
                            _select(context, DrawerDestination.helpCenter),
                      ),
                      itemGap,
                      _DrawerItem(
                        icon: Icons.support_agent_rounded,
                        label: AppStrings.drawerCustomerService,
                        onTap: () =>
                            _select(context, DrawerDestination.customerService),
                      ),
                      itemGap,
                      _DrawerItem(
                        icon: Icons.person_add_alt_1_rounded,
                        label: AppStrings.drawerJoinUs,
                        onTap: () => _select(context, DrawerDestination.joinUs),
                      ),
                      itemGap,
                      _DrawerItem(
                        icon: Icons.logout_rounded,
                        iconColor: AppColors.badgeRed,
                        label: AppStrings.drawerLogout,
                        onTap: () => _select(context, DrawerDestination.logout),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────── header ─────────────────────────

class _DrawerHeader extends StatelessWidget {
  const _DrawerHeader({required this.onClose, this.onCountryTap});

  final VoidCallback onClose;
  final VoidCallback? onCountryTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.scaled(15),
        vertical: context.scaled(16),
      ),
      child: Row(
        children: [
          // First child = right side (RTL): close chevron + title.
          GestureDetector(
            onTap: onClose,
            behavior: HitTestBehavior.opaque,
            child: Icon(
              Icons.chevron_right_rounded,
              size: context.scaled(32),
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(width: context.scaled(8)),
          const Text(AppStrings.drawerTitle, style: AppTextStyles.drawerTitle),
          const Spacer(),
          _CountryPill(onTap: onCountryTap),
        ],
      ),
    );
  }
}

class _CountryPill extends StatelessWidget {
  const _CountryPill({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.keyboard_arrow_down_rounded,
            size: context.scaled(22),
            color: AppColors.textPrimary,
          ),
          SizedBox(width: context.scaled(6)),
          _EgyptFlag(),
        ],
      ),
    );
  }
}

/// Simple drawn flag (red / white / black) so no asset is needed.
/// Swap for `SvgPicture.asset(...)` if you add flutter_svg.
class _EgyptFlag extends StatelessWidget {
  const _EgyptFlag();

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset('assets\Images\egypt.svg');
  }
}

// ───────────────────────── profile ─────────────────────────

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({
    required this.profile,
    required this.city,
    required this.onTap,
  });

  final DrawerProfile profile;
  final String city;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final avatarSize = context.scaled(56);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(context.scaled(8)),
      child: Row(
        children: [
          Container(
            width: avatarSize,
            height: avatarSize,
            padding: EdgeInsets.all(context.scaled(2)),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 1.5),
            ),
            child: ClipOval(
              child: profile.avatarUrl == null
                  ? const ColoredBox(
                      color: AppColors.imagePlaceholder,
                      child: Center(
                        child: Icon(Icons.person, color: AppColors.textMuted),
                      ),
                    )
                  : AppNetworkImage(url: profile.avatarUrl!),
            ),
          ),
          SizedBox(width: context.scaled(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.drawerName,
                ),
                Text(city, style: AppTextStyles.drawerCity),
              ],
            ),
          ),
          Icon(
            Icons.chevron_left_rounded,
            size: context.scaled(28),
            color: AppColors.textPrimary,
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── menu item ─────────────────────────

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.badge = 0,
    this.iconColor = AppColors.primary,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int badge;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.scaled(8));

    return Material(
      color: AppColors.drawerItem,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: context.scaled(50),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.scaled(14)),
            child: Row(
              children: [
                Icon(icon, size: context.scaled(24), color: iconColor),
                SizedBox(width: context.scaled(12)),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.drawerItem,
                  ),
                ),
                if (badge > 0) _CountDot(count: badge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CountDot extends StatelessWidget {
  const _CountDot({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final size = context.scaled(18);

    return CircleAvatar(
      radius: size / 1.7,
      backgroundColor: AppColors.badgeRed,
      child: Text('$count', style: AppTextStyles.badgeCount),
    );
  }
}
