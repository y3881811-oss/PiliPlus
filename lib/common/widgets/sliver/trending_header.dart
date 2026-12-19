import 'package:flutter/foundation.dart' show clampDouble;
import 'package:flutter/rendering.dart' show RenderSliverToBoxAdapter;
import 'package:material_ui/material_ui.dart';

class TrendingHeader extends SliverToBoxAdapter {
  const TrendingHeader({
    super.key,
    required this.offset,
    required this.onScrollRatioChanged,
    required super.child,
  });

  final double offset;
  final ValueChanged<double> onScrollRatioChanged;

  @override
  RenderSliverToBoxAdapter createRenderObject(BuildContext context) {
    return RenderTrendingHeader(
      offset: offset,
      onScrollRatioChanged: onScrollRatioChanged,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderTrendingHeader renderObject,
  ) {
    renderObject.offset = offset;
  }
}

class RenderTrendingHeader extends RenderSliverToBoxAdapter {
  RenderTrendingHeader({
    required this.offset,
    required this.onScrollRatioChanged,
  });

  double offset;
  double? _scrollRatio;
  final ValueChanged<double> onScrollRatioChanged;

  @override
  void performLayout() {
    super.performLayout();
    final scrollOffset = constraints.scrollOffset;
<<<<<<< HEAD
    final scrollRatio = clampDouble(scrollOffset / offset, 0.0, 1.0);
=======
    final scrollRatio = clampDouble(
      scrollOffset / (geometry!.scrollExtent - offset),
      0.0,
      1.0,
    );
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
    if (_scrollRatio != scrollRatio) {
      _scrollRatio = scrollRatio;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        onScrollRatioChanged(scrollRatio);
      });
    }
  }
}
