import 'package:flutter/rendering.dart'
    show
        Offset,
        TextSpan,
        TextScaler,
        InlineSpan,
        TextPainter,
        PaintingContext,
        RenderParagraph,
        TextStyle;

const String _kEllipsis = '\u2026';

class RenderParagraphEllipsis extends RenderParagraph {
  RenderParagraphEllipsis(
    super.text, {
    super.textAlign,
    required super.textDirection,
    super.softWrap,
    super.overflow,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    // ignore: deprecated_member_use
    super.textScaleFactor,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    super.textScaler,
    super.maxLines,
    super.locale,
    super.strutStyle,
    super.textWidthBasis,
    super.textHeightBehavior,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
    super.hyphens,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    super.hyphens,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    super.hyphens,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    super.children,
    super.selectionColor,
    super.registrar,
  });

  TextPainter? _ellipsisPainter;

  TextSpan _getTextSpan([TextStyle? style]) {
    return TextSpan(
      text: _kEllipsis,
      style: style ?? textPainter.text?.style,
    );
  }

  void _initEllipsisPainterIfNeeded() {
    if (_ellipsisPainter != null) return;
    _ellipsisPainter = TextPainter(
      text: _getTextSpan(),
      locale: locale,
      textScaler: textScaler,
      textDirection: textDirection,
    )..layout();
  }

  void _disposeEllipsis() {
    if (_ellipsisPainter != null) {
      _ellipsisPainter!.dispose();
      _ellipsisPainter = null;
    }
  }

  @override
  set textScaler(TextScaler value) {
    if (textPainter.textScaler == value) {
      return;
    }
    _ellipsisPainter
      ?..textScaler = value
      ..layout();
    super.textScaler = value;
  }

  @override
  set text(InlineSpan value) {
    if (_ellipsisPainter != null) {
      final text = _getTextSpan(value.style);
      switch (_ellipsisPainter!.text!.compareTo(text)) {
        case .paint:
          _ellipsisPainter!.text = text;
        case .layout:
          _ellipsisPainter!
            ..text = text
            ..layout();
        default:
      }
    }
    super.text = value;
  }

  @override
  void performLayout() {
    super.performLayout();
    if (textPainter.didExceedMaxLines &&
        textPainter.layoutCache?.lineMetrics.last.width == 0.0) {
      _initEllipsisPainterIfNeeded();
    } else {
      _disposeEllipsis();
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    super.paint(context, offset);
    if (_ellipsisPainter != null) {
      _ellipsisPainter!.paint(
        context.canvas,
        offset + Offset(0, textPainter.height - _ellipsisPainter!.height),
      );
    }
  }

  @override
  void dispose() {
    _disposeEllipsis();
    super.dispose();
  }
}
