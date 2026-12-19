<<<<<<< HEAD
import 'package:flutter/widgets.dart' show ScrollController, Curves;
=======
import 'package:flutter/widgets.dart'
    show ScrollController, Curves, ScrollPosition;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2

extension ScrollControllerExt on ScrollController {
  void animToTop() => animTo(0);

  void animTo(
    double offset, {
    Duration duration = const Duration(milliseconds: 500),
  }) {
    if (!hasClients) return;
<<<<<<< HEAD
    if ((offset - this.offset).abs() >= position.viewportDimension * 7) {
=======
    position.animTo(offset, duration: duration);
  }

  void jumpToTop() {
    if (!hasClients) return;
    position.jumpToTop();
  }
}

extension ScrollPositionExt on ScrollPosition {
  void animToTop() => animTo(0);

  void animTo(
    double offset, {
    Duration duration = const Duration(milliseconds: 500),
  }) {
    if ((offset - pixels).abs() >= viewportDimension * 7) {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
      jumpTo(offset);
    } else {
      animateTo(
        offset,
        duration: duration,
        curve: Curves.easeInOut,
      );
    }
  }

  void jumpToTop() {
<<<<<<< HEAD
    if (!hasClients) return;
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
    jumpTo(0);
  }
}
