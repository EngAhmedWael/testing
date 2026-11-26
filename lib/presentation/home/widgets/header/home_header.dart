import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/count_badge.dart';
import '../../cubit/home_cubit.dart';
import '../../cubit/home_state.dart';
import 'app_logo.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final iconGap = SizedBox(width: context.scaled(20));

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
      child: Column(
        children: [
          SizedBox(height: context.scaled(8)),
          const AppLogo(),
          SizedBox(height: context.scaled(16)),
          BlocBuilder<HomeCubit, HomeState>(
            buildWhen: (p, c) =>
                p.selectedCity != c.selectedCity ||
                p.unreadChats != c.unreadChats ||
                p.unreadNotifications != c.unreadNotifications,
            builder: (context, state) {
              return Row(
                children: [
                  _CitySelector(city: state.selectedCity),
                  const Spacer(),
                  BadgedIcon(
                    icon: Icons.sms_outlined,
                    count: state.unreadChats,
                  ),
                  iconGap,
                  BadgedIcon(
                    icon: Icons.notifications_none_rounded,
                    count: state.unreadNotifications,
                  ),
                  iconGap,
                  BadgedIcon(
                    icon: Icons.menu_rounded,
                    onTap: () => Scaffold.of(context).openEndDrawer(),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CitySelector extends StatelessWidget {
  const _CitySelector({required this.city});

  final String city;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(city, style: AppTextStyles.headerCity),
        SizedBox(width: context.scaled(6)),
        Icon(
          Icons.keyboard_arrow_down_rounded,
          size: context.scaled(26),
          color: AppColors.textPrimary,
        ),
      ],
    );
  }
}
