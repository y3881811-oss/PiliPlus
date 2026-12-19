import 'package:flutter/gestures.dart'
<<<<<<< HEAD
    show ScaleGestureRecognizer, RecognizerCallback, GestureRecognizer;
=======
    show
        ScaleGestureRecognizer,
        RecognizerCallback,
        GestureRecognizer,
        PointerEvent,
        PointerDownEvent;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2

mixin PlayerGestureMixin on GestureRecognizer {
  bool isPosAllowed = true;

  @override
  T? invokeCallback<T>(
    String name,
    RecognizerCallback<T> callback, {
    String Function()? debugReport,
  }) {
    if (!isPosAllowed) return null;
    return super.invokeCallback(name, callback, debugReport: debugReport);
  }
}

class PlayerScaleGestureRecognizer extends ScaleGestureRecognizer
    with PlayerGestureMixin {
  PlayerScaleGestureRecognizer({
    super.debugOwner,
    super.supportedDevices,
    super.allowedButtonsFilter,
    super.dragStartBehavior,
    super.trackpadScrollCausesScale,
    super.trackpadScrollToScaleFactor,
  });
<<<<<<< HEAD
=======

  @override
  void handleEvent(PointerEvent event) {
    super.handleEvent(event);
    if (event is PointerDownEvent && pointerCount >= 2) {
      resolve(.accepted);
    }
  }
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
}
