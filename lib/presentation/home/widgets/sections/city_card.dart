import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../data/models/city_model.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_network_image.dart';

class CityCard extends StatelessWidget {
  const CityCard({super.key, required this.city, this.onTap});

  final CityModel city;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppCard(
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppNetworkImage(url: city.imageUrl),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x33000000), Color(0x99000000)],
                ),
              ),
            ),
            Align(
              alignment: const Alignment(0, -0.1),
              child: Text(city.name, style: AppTextStyles.cityName),
            ),
            PositionedDirectional(
              start: context.scaled(12),
              end: context.scaled(12),
              bottom: context.scaled(14),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${AppStrings.forSaleCount} : ${city.saleCount}',
                    style: AppTextStyles.cityCount,
                  ),
                  SizedBox(height: context.scaled(4)),
                  Text(
                    '${AppStrings.forRentCount} : ${city.rentCount}',
                    style: AppTextStyles.cityCount,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
