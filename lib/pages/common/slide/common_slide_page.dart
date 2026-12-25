import 'dart:math' show max;

import 'package:PiliPlus/common/widgets/gesture/horizontal_drag_gesture_recognizer.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:flutter/gestures.dart' show HorizontalDragGestureRecognizer;
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

abstract class CommonSlidePage extends StatefulWidget {
  const CommonSlidePage({super.key, this.enableSlide = true});

  final bool enableSlide;
}

mixin CommonSlideMixin<T extends CommonSlidePage> on State<T>, TickerProvider {
  static const double offset = 30.0;
  double? _downDx;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  late double _maxWidth;
  double get maxWidth => _maxWidth;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  double get width => (context.findRenderObject() as RenderBox).size.width;

  late double _maxWidth;

<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late bool _isRTL = false;
  late final bool enableSlide;
  late final AnimationController _animController;
  SlideDragGestureRecognizer? _slideDragGestureRecognizer;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  static bool slideDismissReplyPage = Pref.slideDismissReplyPage;

  bool isDxAllowed(double dx) {
    return enableSlide
        ? dx > CommonSlideMixin.offset &&
              dx < maxWidth - CommonSlideMixin.offset
        : true;
  }

  TabBarDragGestureRecognizer horizontalDragGestureRecognizer() {
    return TabBarDragGestureRecognizer(isDxAllowed: isDxAllowed);
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  static bool slideDismissReplyPage = Pref.slideDismissReplyPage;

  bool isTabBarDxAllowed(double dx) {
    _maxWidth = width;
    return enableSlide
        ? dx > CommonSlideMixin.offset &&
              dx < _maxWidth - CommonSlideMixin.offset
        : true;
  }

  bool _isSlideDxAllowed(double dx) {
    _maxWidth = width;
    final isLTR = dx <= offset;
    final isRTL = dx >= _maxWidth - offset;
    if (isLTR || isRTL) {
      _isRTL = isRTL;
      return true;
    }
    return false;
  }

  TabBarDragGestureRecognizer horizontalDragGestureRecognizer() {
    return TabBarDragGestureRecognizer(isDxAllowed: isTabBarDxAllowed);
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  late ThemeData theme;

  @override
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  void didChangeDependencies() {
    super.didChangeDependencies();
    theme = Theme.of(context);
  }

  @override
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  void initState() {
    super.initState();
    enableSlide = widget.enableSlide && slideDismissReplyPage;
    if (enableSlide) {
      _animController = AnimationController(
        vsync: this,
        reverseDuration: const Duration(milliseconds: 500),
      );
      _slideDragGestureRecognizer =
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          SlideDragGestureRecognizer(
              isDxAllowed: (double dx) {
                final isLTR = dx <= offset;
                final isRTL = dx >= _maxWidth - offset;
                if (isLTR || isRTL) {
                  _isRTL = isRTL;
                  return true;
                }
                return false;
              },
            )
=======
          SlideDragGestureRecognizer(isDxAllowed: _isSlideDxAllowed)
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
          SlideDragGestureRecognizer(isDxAllowed: _isSlideDxAllowed)
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          SlideDragGestureRecognizer(isDxAllowed: _isSlideDxAllowed)
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            ..onStart = _onDragStart
            ..onUpdate = _onDragUpdate
            ..onEnd = _onDragEnd
            ..onCancel = _onDragEnd;
    }
  }

  @override
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  void didChangeDependencies() {
    super.didChangeDependencies();
    theme = Theme.of(context);
  }

  @override
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  void dispose() {
    if (enableSlide) {
      _animController.dispose();
      _slideDragGestureRecognizer?.dispose();
      _slideDragGestureRecognizer = null;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (enableSlide) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      return LayoutBuilder(
        builder: (context, constraints) {
          _maxWidth = constraints.maxWidth;
          return AnimatedBuilder(
            animation: _animController,
            builder: (context, child) {
              return Align(
                alignment: AlignmentDirectional.topStart,
                heightFactor: 1 - _animController.value,
                child: child,
              );
            },
            child: buildPage(),
          );
        },
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      return AnimatedBuilder(
        animation: _animController,
        builder: (context, child) => Align(
          alignment: .topStart,
          heightFactor: 1 - _animController.value,
          child: child,
        ),
        child: buildPage(),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      );
    }
    return buildPage();
  }

  Widget buildPage();

  Widget buildList() => throw UnimplementedError();

  void _onDragEnd([_]) {
    if (_downDx == null) return;
    final dx = _downDx!;
    if (_animController.value * _maxWidth + (_isRTL ? (_maxWidth - dx) : dx) >=
        100) {
      Get.back();
    } else {
      _animController.reverse();
    }
    _downDx = null;
  }

  void _onDragStart(DragStartDetails details) {
    _downDx = details.localPosition.dx;
  }

  void _onDragUpdate(DragUpdateDetails details) {
    final from = _downDx!;
    final to = details.localPosition.dx;
    _animController.value = max(0, _isRTL ? from - to : to - from) / _maxWidth;
  }

  Widget slideList() => Listener(
    onPointerDown: (event) => _slideDragGestureRecognizer?.addPointer(event),
    child: buildList(),
  );
}

typedef IsDxAllowed = bool Function(double dx);

class SlideDragGestureRecognizer extends HorizontalDragGestureRecognizer {
  SlideDragGestureRecognizer({
    super.debugOwner,
    super.supportedDevices,
    super.allowedButtonsFilter,
    required this.isDxAllowed,
  });

  final IsDxAllowed isDxAllowed;

  @override
  bool isPointerAllowed(PointerEvent event) {
    return isDxAllowed(event.localPosition.dx) && super.isPointerAllowed(event);
  }
}

class TabBarDragGestureRecognizer
    extends CustomHorizontalDragGestureRecognizer {
  TabBarDragGestureRecognizer({
    super.debugOwner,
    super.supportedDevices,
    super.allowedButtonsFilter,
    required this.isDxAllowed,
  });

  final IsDxAllowed isDxAllowed;

  @override
  bool isPointerAllowed(PointerEvent event) {
    return isDxAllowed(event.localPosition.dx) && super.isPointerAllowed(event);
  }
}
