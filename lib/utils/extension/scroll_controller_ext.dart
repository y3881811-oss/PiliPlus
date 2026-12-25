<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:flutter/widgets.dart' show ScrollController, Curves;
=======
import 'package:flutter/widgets.dart'
    show ScrollController, Curves, ScrollPosition;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:flutter/widgets.dart'
    show ScrollController, Curves, ScrollPosition;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:flutter/widgets.dart'
    show ScrollController, Curves, ScrollPosition;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

extension ScrollControllerExt on ScrollController {
  void animToTop() => animTo(0);

  void animTo(
    double offset, {
    Duration duration = const Duration(milliseconds: 500),
  }) {
    if (!hasClients) return;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    if ((offset - this.offset).abs() >= position.viewportDimension * 7) {
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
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
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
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
<<<<<<< HEAD
<<<<<<< HEAD
    if (!hasClients) return;
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    jumpTo(0);
  }
}
