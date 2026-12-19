import 'package:flutter/rendering.dart' show RenderProxyBox;
import 'package:flutter/widgets.dart';

class SimpleColoredBox extends ColoredBox {
  const SimpleColoredBox({
<<<<<<< HEAD
    required super.color,
    super.isAntiAlias,
    super.child,
    super.key,
=======
    super.key,
    required super.color,
    super.isAntiAlias,
    super.child,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderSimpleColoredBox(color: color, isAntiAlias: isAntiAlias);
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderSimpleColoredBox renderObject,
  ) {
    renderObject
      ..color = color
      ..isAntiAlias = isAntiAlias;
  }
}

class RenderSimpleColoredBox extends RenderProxyBox {
  RenderSimpleColoredBox({
    required this._color,
    required this._isAntiAlias,
<<<<<<< HEAD
  });

  Color get color => _color;
  Color _color;
  set color(Color value) {
    if (value == _color) {
      return;
    }
    _color = value;
    markNeedsPaint();
  }

  bool get isAntiAlias => _isAntiAlias;
  bool _isAntiAlias;
  set isAntiAlias(bool value) {
    if (value == _isAntiAlias) {
      return;
    }
    _isAntiAlias = value;
=======
  }) : _paint = Paint()
         ..color = _color
         ..isAntiAlias = _isAntiAlias;

  late final Paint _paint;

  Color _color;
  set color(Color value) {
    if (value == _color) return;
    _color = value;
    _paint.color = value;
    markNeedsPaint();
  }

  bool _isAntiAlias;
  set isAntiAlias(bool value) {
    if (value == _isAntiAlias) return;
    _isAntiAlias = value;
    _paint.isAntiAlias = value;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (size > Size.zero) {
<<<<<<< HEAD
      context.canvas.drawRect(
        offset & size,
        Paint()
          ..isAntiAlias = isAntiAlias
          ..color = color,
      );
=======
      context.canvas.drawRect(offset & size, _paint);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
    }
    if (child != null) {
      context.paintChild(child!, offset);
    }
  }
}
