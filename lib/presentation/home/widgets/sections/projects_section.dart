import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../shared/widgets/horizontal_card_list.dart';
import '../../../shared/widgets/section_header.dart';
import '../../cubit/home_cubit.dart';
import '../../cubit/home_state.dart';
import '../listing/project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (p, c) =>
          p.projects != c.projects || p.favoriteIds != c.favoriteIds,
      builder: (context, state) {
        final projects = state.projects;
        final cubit = context.read<HomeCubit>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(title: AppStrings.topProjects),
            SizedBox(height: context.scaled(16)),
            HorizontalCardList(
              height: context.scaled(340),
              itemWidth: context.scaled(229),
              itemCount: projects.length,
              itemBuilder: (context, index) {
                final project = projects[index];
                return ProjectCard(
                  project: project,
                  isFavorite: state.isFavorite(project.id),
                  onFavoriteTap: () => cubit.toggleFavorite(project.id),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
