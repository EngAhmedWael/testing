import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../cubit/home_cubit.dart';
import '../../cubit/home_state.dart';
import '../../cubit/home_ui_types.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();

    return BlocSelector<HomeCubit, HomeState, BottomNavDestination>(
      selector: (state) => state.destination,
      builder: (context, selected) => _buildBar(context, cubit, selected),
    );
  }

  Widget _buildBar(
    BuildContext context,
    HomeCubit cubit,
    BottomNavDestination selected,
  ) {
    final barHeight = context.scaled(78);
    final lift = context.scaled(24);
    final centerSize = context.scaled(64);

    Widget item(BottomNavDestination destination) {
      return Expanded(
        child: _NavItem(
          destination: destination,
          isSelected: destination == selected,
          onTap: () => cubit.selectDestination(destination),
        ),
      );
    }

    return SafeArea(
      top: false,
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: SizedBox(
            height: barHeight + lift,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: barHeight,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x14000000),
                          blurRadius: 12,
                          offset: Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        item(BottomNavDestination.developers),
                        item(BottomNavDestination.market),
                        const Expanded(child: SizedBox.shrink()),
                        item(BottomNavDestination.offers),
                        item(BottomNavDestination.myProperties),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: GestureDetector(
                    onTap: () =>
                        cubit.selectDestination(BottomNavDestination.home),
                    child: Container(
                      width: centerSize,
                      height: centerSize,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.home_work_rounded,
                        color: AppColors.white,
                        size: context.scaled(32),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.destination,
    required this.isSelected,
    required this.onTap,
  });

  final BottomNavDestination destination;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primary : AppColors.navLabel;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(destination.icon, size: context.scaled(28), color: color),
          SizedBox(height: context.scaled(4)),
          Text(
            destination.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.navLabel.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

extension on BottomNavDestination {
  String get label {
    switch (this) {
      case BottomNavDestination.developers:
        return AppStrings.navDevelopers;
      case BottomNavDestination.market:
        return AppStrings.navMarket;
      case BottomNavDestination.offers:
        return AppStrings.navOffers;
      case BottomNavDestination.myProperties:
        return AppStrings.navMyProperties;
      case BottomNavDestination.home:
        return '';
    }
  }

  IconData get icon {
    switch (this) {
      case BottomNavDestination.developers:
        return Icons.domain_rounded;
      case BottomNavDestination.market:
        return Icons.storefront_outlined;
      case BottomNavDestination.offers:
        return Icons.local_fire_department_outlined;
      case BottomNavDestination.myProperties:
        return Icons.apartment_rounded;
      case BottomNavDestination.home:
        return Icons.home_work_rounded;
    }
  }
}
