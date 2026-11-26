import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/repositories/home_repository.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../cubit/home_ui_types.dart';
import '../widgets/bottom_nav/home_bottom_nav_bar.dart';
import '../widgets/drawer/home_drawer.dart';
import 'home_content.dart';

/// Entry point of the feature: creates the Cubit and hands it to the view.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.repository});

  final HomeRepository repository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (_) => HomeCubit(repository: repository)..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // RTL: the menu icon sits on the left, so the drawer slides from the
      // left too (`endDrawer`). Use `drawer` instead to open from the right.
      endDrawer: HomeDrawer(
        profile: const DrawerProfile(name: AppStrings.drawerUserName),
        onSelected: (destination) {
          // TODO(navigation): route each destination to its screen.
          switch (destination) {
            case DrawerDestination.logout:
              // TODO(auth): sign the user out.
              break;
            default:
              break;
          }
        },
      ),
      bottomNavigationBar: const HomeBottomNavBar(),
      body: SafeArea(
        bottom: false,
        child: BlocSelector<HomeCubit, HomeState, HomeStatus>(
          selector: (state) => state.status,
          builder: (context, status) {
            return switch (status) {
              HomeStatus.loading =>
                const Center(child: CircularProgressIndicator()),
              HomeStatus.failure => const _ErrorView(),
              HomeStatus.success => const HomeContent(),
            };
          },
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(cubit.state.errorMessage ?? AppStrings.genericError),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: cubit.load,
            child: const Text(AppStrings.retry),
          ),
        ],
      ),
    );
  }
}
