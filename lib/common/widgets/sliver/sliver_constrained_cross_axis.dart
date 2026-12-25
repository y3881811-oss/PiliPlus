import 'package:flutter/rendering.dart'
    show RenderSliverConstrainedCrossAxis, SliverHitTestResult, RenderSliver;
import 'package:material_ui/material_ui.dart';

class CenteredSliverConstrainedCrossAxis extends SliverConstrainedCrossAxis {
  const CenteredSliverConstrainedCrossAxis({
    super.key,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
    this.callback,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    this.callback,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    this.callback,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required super.maxExtent,
    required super.sliver,
  });

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
  final ValueChanged<bool>? callback;

>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  final ValueChanged<bool>? callback;

>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  final ValueChanged<bool>? callback;

>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  @override
  Widget build(BuildContext context) {
    return SliverZeroFlexParentDataWidget(
      sliver: _CenteredSliverConstrainedCrossAxis(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
        callback: callback,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        callback: callback,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        callback: callback,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        maxExtent: maxExtent,
        sliver: sliver,
      ),
    );
  }
}

class _CenteredSliverConstrainedCrossAxis extends SliverConstrainedCrossAxis_ {
  const _CenteredSliverConstrainedCrossAxis({
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
    this.callback,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    this.callback,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    this.callback,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required super.maxExtent,
    required super.sliver,
  });

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
  final ValueChanged<bool>? callback;

>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  final ValueChanged<bool>? callback;

>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  final ValueChanged<bool>? callback;

>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  @override
  CenteredRenderSliverConstrainedCrossAxis createRenderObject(
    BuildContext context,
  ) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return CenteredRenderSliverConstrainedCrossAxis(maxExtent: maxExtent);
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return CenteredRenderSliverConstrainedCrossAxis(
      callback: callback,
      maxExtent: maxExtent,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    CenteredRenderSliverConstrainedCrossAxis renderObject,
  ) {
    super.updateRenderObject(context, renderObject);
    renderObject.callback = callback;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }
}

class CenteredRenderSliverConstrainedCrossAxis
    extends RenderSliverConstrainedCrossAxis {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  CenteredRenderSliverConstrainedCrossAxis({required super.maxExtent});

  Offset _offset = .zero;

  @override
  void performLayout() {
    super.performLayout();
    _offset = Offset(
      (constraints.crossAxisExtent - geometry!.crossAxisExtent!) / 2,
      0.0,
    );
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  CenteredRenderSliverConstrainedCrossAxis({
    this.callback,
    required super.maxExtent,
  });

  Offset _offset = .zero;

  ValueChanged<bool>? callback;

  @override
  void performLayout() {
    super.performLayout();
    if (constraints.crossAxisExtent > maxExtent) {
      _offset = Offset((constraints.crossAxisExtent - maxExtent) / 2, 0.0);
      callback?.call(true);
    } else {
      _offset = .zero;
      callback?.call(false);
    }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    super.paint(context, offset + _offset);
  }

  @override
  bool hitTestChildren(
    SliverHitTestResult result, {
    required double mainAxisPosition,
    required double crossAxisPosition,
  }) {
    return super.hitTestChildren(
      result,
      mainAxisPosition: mainAxisPosition,
      crossAxisPosition: crossAxisPosition - _offset.dx,
    );
  }

  @override
  void applyPaintTransform(RenderSliver child, Matrix4 transform) {
    if (_offset.dx != 0) {
      transform.translateByDouble(_offset.dx, 0.0, 0.0, 1.0);
    }
    super.applyPaintTransform(child, transform);
  }
}
