import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../data/models/city_model.dart';
import '../../../shared/widgets/horizontal_card_list.dart';
import '../../../shared/widgets/section_header.dart';
import '../../cubit/home_cubit.dart';
import '../../cubit/home_state.dart';
import 'city_card.dart';

class CitiesSection extends StatelessWidget {
  const CitiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeCubit, HomeState, List<CityModel>>(
      selector: (state) => state.cities,
      builder: (context, cities) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(title: AppStrings.searchByCity),
            SizedBox(height: context.scaled(16)),
            HorizontalCardList(
              height: context.scaled(254),
              itemWidth: context.scaled(185),
              itemCount: cities.length,
              itemBuilder: (context, index) => CityCard(city: cities[index]),
            ),
          ],
        );
      },
    );
  }
}
