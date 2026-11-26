import 'package:flutter/material.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../data/models/news_model.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_network_image.dart';

class NewsCard extends StatelessWidget {
  const NewsCard({super.key, required this.news, this.onTap});

  final NewsModel news;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: context.scaled(124),
              child: AppNetworkImage(url: news.imageUrl),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(context.scaled(14)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      news.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.newsTitle,
                    ),
                    SizedBox(height: context.scaled(8)),
                    Expanded(
                      child: Text(
                        news.description,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.newsBody,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
