import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class VoteDecoration extends Decoration {
  const VoteDecoration({
    required this.color,
    required this.percentage,
    required this.border,
    required this.borderRadius,
  });

  final Color color;
  final double percentage;
  final BoxBorder border;
  final BorderRadius borderRadius;

  @override
  EdgeInsetsGeometry get padding => border.dimensions;

  @override
  Path getClipPath(Rect rect, TextDirection textDirection) {
    return Path()..addRRect(borderRadius.resolve(textDirection).toRRect(rect));
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is VoteDecoration &&
        other.color == color &&
        other.border == border &&
        other.borderRadius == borderRadius &&
        other.percentage == percentage;
  }

  @override
  int get hashCode => Object.hash(color, border, borderRadius, percentage);

  @override
  bool hitTest(Size size, Offset position, {TextDirection? textDirection}) {
    assert((Offset.zero & size).contains(position));
    final Offset center = size.center(Offset.zero);
    final double distance = (position - center).distance;
    return distance <= math.min(size.width, size.height) / 2.0;
  }

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    assert(onChanged != null);
    return _VoteDecorationPainter(this, onChanged);
  }
}

class _VoteDecorationPainter extends BoxPainter {
  _VoteDecorationPainter(this._decoration, super.onChanged);

  final VoteDecoration _decoration;

  Paint? _cachedBackgroundPaint;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Paint _getBackgroundPaint(Rect rect, TextDirection? textDirection) {
=======
  Paint _getBackgroundPaint() {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  Paint _getBackgroundPaint() {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  Paint _getBackgroundPaint() {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    if (_cachedBackgroundPaint == null) {
      final paint = Paint()..color = _decoration.color;
      _cachedBackgroundPaint = paint;
    }

    return _cachedBackgroundPaint!;
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  void _paintBox(
    Canvas canvas,
    Rect rect,
    Paint paint,
    TextDirection? textDirection,
  ) {
    if (_decoration.percentage == 1.0) {
      canvas.drawRRect(
        _decoration.borderRadius.resolve(textDirection).toRRect(rect),
        paint,
      );
    } else {
      final borderRadius = BorderRadius.horizontal(
        left: _decoration.borderRadius.topLeft,
      );
      canvas.drawRRect(
        borderRadius.resolve(textDirection).toRRect(rect),
        paint,
      );
    }
  }

  void _paintBackgroundColor(
    Canvas canvas,
    Rect rect,
    TextDirection? textDirection,
  ) {
    final Rect adjustedRect = _adjustedRectOnOutlinedBorder(
      rect,
      textDirection,
    );
    _paintBox(
      canvas,
      adjustedRect,
      _getBackgroundPaint(rect, textDirection),
      textDirection,
    );
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  void _paintBackgroundColor(
    Canvas canvas,
    Rect rect,
    ImageConfiguration configuration,
    Offset offset,
  ) {
    final percentage = _decoration.percentage;
    if (percentage <= 0) return;
    final paint = _getBackgroundPaint();

    if (percentage >= 1.0) {
      canvas.drawRRect(
        _decoration.borderRadius.toRRect(_adjustedRectOnOutlinedBorder(rect)),
        paint,
      );
      return;
    }

    rect = _adjustedRectOnOutlinedBorder(
      offset &
          Size(
            configuration.size!.width * percentage,
            configuration.size!.height,
          ),
    );
    final borderRadius = BorderRadius.horizontal(
      left: _decoration.borderRadius.topLeft,
    );
    final radius = _decoration.borderRadius.topLeft.x;
    if (rect.width < radius) {
      canvas
        ..save()
        ..clipRect(rect)
        ..drawRRect(
          borderRadius.toRRect(
            .fromLTWH(rect.left, rect.top, radius, rect.height),
          ),
          paint,
        )
        ..restore();
    } else {
      canvas.drawRRect(borderRadius.toRRect(rect), paint);
    }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  double _calculateAdjustedSide(BorderSide side) {
    if (side.color.alpha == 255 && side.style == .solid) {
      return side.strokeInset;
    }
    return 0;
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Rect _adjustedRectOnOutlinedBorder(Rect rect, TextDirection? textDirection) {
=======
  Rect _adjustedRectOnOutlinedBorder(Rect rect) {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  Rect _adjustedRectOnOutlinedBorder(Rect rect) {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  Rect _adjustedRectOnOutlinedBorder(Rect rect) {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final border = _decoration.border as Border;

    final EdgeInsets insets =
        EdgeInsets.fromLTRB(
          _calculateAdjustedSide(border.left),
          _calculateAdjustedSide(border.top),
          _calculateAdjustedSide(border.right),
          _calculateAdjustedSide(border.bottom),
        ) /
        2;

    return Rect.fromLTRB(
      rect.left + insets.left,
      rect.top + insets.top,
      rect.right - insets.right,
      rect.bottom - insets.bottom,
    );
  }

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    assert(configuration.size != null);
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final Rect rect = offset & configuration.size!;
    final TextDirection? textDirection = configuration.textDirection;
    if (_decoration.percentage > 0) {
      final Rect bgRect;
      if (_decoration.percentage == 1.0) {
        bgRect = rect;
      } else {
        bgRect =
            offset &
            Size(
              configuration.size!.width * (_decoration.percentage),
              configuration.size!.height,
            );
      }
      _paintBackgroundColor(canvas, bgRect, textDirection);
    }
=======
    final rect = offset & configuration.size!;
    final textDirection = configuration.textDirection;
    _paintBackgroundColor(canvas, rect, configuration, offset);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    final rect = offset & configuration.size!;
    final textDirection = configuration.textDirection;
    _paintBackgroundColor(canvas, rect, configuration, offset);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    final rect = offset & configuration.size!;
    final textDirection = configuration.textDirection;
    _paintBackgroundColor(canvas, rect, configuration, offset);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    _decoration.border.paint(
      canvas,
      rect,
      shape: .rectangle,
      borderRadius: _decoration.borderRadius.resolve(textDirection),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      textDirection: configuration.textDirection,
=======
      textDirection: textDirection,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      textDirection: textDirection,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      textDirection: textDirection,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );
  }

  @override
  String toString() {
    return 'VotePainter for $_decoration';
  }
}
