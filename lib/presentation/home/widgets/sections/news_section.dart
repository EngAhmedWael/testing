import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../data/models/news_model.dart';
import '../../../shared/widgets/horizontal_card_list.dart';
import '../../../shared/widgets/section_header.dart';
import '../../cubit/home_cubit.dart';
import '../../cubit/home_state.dart';
import 'news_card.dart';

class NewsSection extends StatelessWidget {
  const NewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeCubit, HomeState, List<NewsModel>>(
      selector: (state) => state.news,
      builder: (context, news) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(title: AppStrings.topNews),
            SizedBox(height: context.scaled(16)),
            HorizontalCardList(
              height: context.scaled(300),
              itemWidth: context.scaled(249),
              itemCount: news.length,
              itemBuilder: (context, index) => NewsCard(news: news[index]),
            ),
          ],
        );
      },
    );
  }
}
