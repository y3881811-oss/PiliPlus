<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'dart:ui' as ui show Hyphens;

>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'dart:ui' as ui show Hyphens;

>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'dart:ui' as ui show Hyphens;

>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/widgets/flutter/text/text.dart';
import 'package:PiliPlus/common/widgets/text_more/rich_text_more.dart';
import 'package:material_ui/material_ui.dart';

class TextMore extends BaseText {
  const TextMore(
    super.data, {
    super.key,
    super.style,
    super.strutStyle,
    super.textAlign,
    super.textDirection,
    super.locale,
    super.softWrap,
    super.overflow,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    super.textScaleFactor,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    super.textScaler,
    super.maxLines,
    super.semanticsLabel,
    super.semanticsIdentifier,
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
    super.selectionColor,
    required this.primary,
    this.onShowMore,
  });

  const TextMore.rich(
    super.textSpan, {
    super.key,
    super.style,
    super.strutStyle,
    super.textAlign,
    super.textDirection,
    super.locale,
    super.softWrap,
    super.overflow,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    super.textScaleFactor,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    super.textScaler,
    super.maxLines,
    super.semanticsLabel,
    super.semanticsIdentifier,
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
    super.selectionColor,
    required this.primary,
    this.onShowMore,
  }) : super.rich();

  final Color primary;

  final VoidCallback? onShowMore;

  @override
  Widget createRichText({
    required TextAlign textAlign,
    TextDirection? textDirection,
    Locale? locale,
    required bool softWrap,
    required TextOverflow overflow,
    required TextScaler textScaler,
    int? maxLines,
    StrutStyle? strutStyle,
    required TextWidthBasis textWidthBasis,
    TextHeightBehavior? textHeightBehavior,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
    required ui.Hyphens hyphens,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    required ui.Hyphens hyphens,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    required ui.Hyphens hyphens,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required Color selectionColor,
    required TextSpan text,
  }) {
    return RichTextMore(
      textAlign: textAlign,
      textDirection: textDirection,
      locale: locale,
      softWrap: softWrap,
      overflow: overflow,
      textScaler: textScaler,
      maxLines: maxLines,
      strutStyle: strutStyle,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
      hyphens: hyphens,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      hyphens: hyphens,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      hyphens: hyphens,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      selectionColor: selectionColor,
      text: text,
      primary: primary,
      onShowMore: onShowMore,
    );
  }
}
