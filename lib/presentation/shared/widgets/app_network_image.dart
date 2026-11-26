import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Fills the space it is given. Shows a neutral placeholder while loading
/// or when the image fails, so layout never breaks offline.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({super.key, required this.url, this.fit = BoxFit.cover});

  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Image.network(
        url,
        fit: fit,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : const _ImagePlaceholder(),
        errorBuilder: (context, error, stackTrace) =>
            const _ImagePlaceholder(icon: Icons.image_not_supported_outlined),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({this.icon = Icons.image_outlined});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.imagePlaceholder,
      child: Center(child: Icon(icon, color: AppColors.textMuted)),
    );
  }
}
