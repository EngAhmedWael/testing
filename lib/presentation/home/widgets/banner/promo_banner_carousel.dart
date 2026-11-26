import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../shared/widgets/page_dots.dart';
import '../../cubit/home_cubit.dart';
import '../../cubit/home_state.dart';
import '../../cubit/home_ui_types.dart';
import 'promo_banner_slide.dart';

class PromoBannerCarousel extends StatefulWidget {
  const PromoBannerCarousel({super.key, required this.carouselId});

  final CarouselId carouselId;

  @override
  State<PromoBannerCarousel> createState() => _PromoBannerCarouselState();
}

class _PromoBannerCarouselState extends State<PromoBannerCarousel> {
  final PageController _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int index, int count) {
    if (index < 0 || index >= count) return;
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.carouselId;

    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (p, c) =>
          p.bannersFor(id) != c.bannersFor(id) ||
          p.pageIndexOf(id) != c.pageIndexOf(id),
      builder: (context, state) => _buildCarousel(context, state),
    );
  }

  Widget _buildCarousel(BuildContext context, HomeState state) {
    final banners = state.bannersFor(widget.carouselId);
    final current = state.pageIndexOf(widget.carouselId);

    final isFullBleed = context.isMobile;
    final height = context.responsive(
      mobile: context.scaled(146),
      tablet: 240.0,
      desktop: 320.0,
    );

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isFullBleed ? 0 : context.pagePadding,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(isFullBleed ? 0 : 20),
            child: SizedBox(
              height: height,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _controller,
                    itemCount: banners.length,
                    onPageChanged: (index) => context
                        .read<HomeCubit>()
                        .setPageIndex(widget.carouselId, index),
                    itemBuilder: (context, index) =>
                        PromoBannerSlide(banner: banners[index]),
                  ),
                  // RTL: the start (right) side goes back, the end (left) goes forward.
                  PositionedDirectional(
                    start: context.scaled(12),
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: _ArrowButton(
                        icon: Icons.chevron_left_rounded,
                        onTap: () => _goTo(current - 1, banners.length),
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    end: context.scaled(12),
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: _ArrowButton(
                        icon: Icons.chevron_right_rounded,
                        onTap: () => _goTo(current + 1, banners.length),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: context.scaled(16)),
        PageDots(count: banners.length, index: current),
      ],
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final size = context.scaled(34);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: AppColors.overlay,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.white, size: context.scaled(22)),
      ),
    );
  }
}
