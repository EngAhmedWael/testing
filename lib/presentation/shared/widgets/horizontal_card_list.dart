import 'package:flutter/material.dart';

import '../../../core/responsive/responsive.dart';

/// Horizontally scrolling row of fixed-width cards.
/// Reports the index of the left-most visible card (used for page dots).
class HorizontalCardList extends StatefulWidget {
  const HorizontalCardList({
    super.key,
    required this.height,
    required this.itemWidth,
    required this.itemCount,
    required this.itemBuilder,
    this.spacing = 12,
    this.onIndexChanged,
  });

  final double height;
  final double itemWidth;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double spacing;
  final ValueChanged<int>? onIndexChanged;

  @override
  State<HorizontalCardList> createState() => _HorizontalCardListState();
}

class _HorizontalCardListState extends State<HorizontalCardList> {
  late final ScrollController _controller = ScrollController()
    ..addListener(_onScroll);
  int _lastIndex = 0;

  @override
  void dispose() {
    _controller
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    final callback = widget.onIndexChanged;
    if (callback == null || !_controller.hasClients || widget.itemCount == 0) {
      return;
    }
    final extent = widget.itemWidth + widget.spacing;
    final index =
        (_controller.offset / extent).round().clamp(0, widget.itemCount - 1);
    if (index != _lastIndex) {
      _lastIndex = index.toInt();
      callback(_lastIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: ListView.separated(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
        itemCount: widget.itemCount,
        separatorBuilder: (_, __) => SizedBox(width: widget.spacing),
        itemBuilder: (context, index) => SizedBox(
          width: widget.itemWidth,
          child: widget.itemBuilder(context, index),
        ),
      ),
    );
  }
}
