<<<<<<< HEAD
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart'
    show ExtendedNestedScrollViewState;
import 'package:flutter/widgets.dart' show Element, Curves;

extension ExtendedNestedScrollViewStateExt on ExtendedNestedScrollViewState {
  void refresh() {
    if (mounted) {
      (context as Element).markNeedsBuild();
    }
  }
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart'
    show ExtendedNestedScrollViewState;
import 'package:flutter/widgets.dart' show Curves;

extension ExtendedNestedScrollViewStateExt on ExtendedNestedScrollViewState {
  void refresh() => context.refresh();
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2

  void animToTop() {
    if (mounted) {
      final position = innerNestedPositions.first;
      if (position.pixels >= position.viewportDimension * 7) {
        position.localJumpTo(0);
      } else {
        outerController.animateTo(
          outerController.offset,
          curve: Curves.easeInOut,
          duration: const Duration(milliseconds: 500),
        );
      }
    }
  }
}
