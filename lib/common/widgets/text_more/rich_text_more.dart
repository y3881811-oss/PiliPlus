import 'package:PiliPlus/common/widgets/text_more/paragraph_more.dart';
import 'package:material_ui/material_ui.dart';

class RichTextMore extends RichText {
  RichTextMore({
    super.key,
    required super.text,
    super.textAlign,
    super.textDirection,
    super.softWrap,
    super.overflow,
<<<<<<< HEAD
<<<<<<< HEAD
    // ignore: deprecated_member_use
    super.textScaleFactor,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
    super.textScaler,
    super.maxLines,
    super.locale,
    super.strutStyle,
    super.textWidthBasis,
    super.textHeightBehavior,
<<<<<<< HEAD
<<<<<<< HEAD
=======
    super.hyphens,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    super.hyphens,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
    super.selectionRegistrar,
    super.selectionColor,
    required this.primary,
    this.onShowMore,
  });

  final Color primary;

  final VoidCallback? onShowMore;

  @override
  RenderParagraphMore createRenderObject(BuildContext context) {
    return RenderParagraphMore(
      text,
      textAlign: textAlign,
      textDirection: textDirection ?? Directionality.of(context),
      softWrap: softWrap,
      overflow: overflow,
      textScaler: textScaler,
      maxLines: maxLines,
      strutStyle: strutStyle,
      textWidthBasis: textWidthBasis,
<<<<<<< HEAD
<<<<<<< HEAD
=======
      hyphens: hyphens,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      hyphens: hyphens,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
      textHeightBehavior: textHeightBehavior,
      locale: locale ?? Localizations.maybeLocaleOf(context),
      registrar: selectionRegistrar,
      selectionColor: selectionColor,
      primary: primary,
      onShowMore: onShowMore,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderParagraphMore renderObject,
  ) {
    renderObject
      ..setText((text: text, primary: primary))
      ..textAlign = textAlign
      ..textDirection = textDirection ?? Directionality.of(context)
      ..softWrap = softWrap
      ..overflow = overflow
      ..textScaler = textScaler
      ..maxLines = maxLines
      ..strutStyle = strutStyle
      ..textWidthBasis = textWidthBasis
      ..textHeightBehavior = textHeightBehavior
<<<<<<< HEAD
<<<<<<< HEAD
=======
      ..hyphens = hyphens
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      ..hyphens = hyphens
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
      ..locale = locale ?? Localizations.maybeLocaleOf(context)
      ..registrar = selectionRegistrar
      ..selectionColor = selectionColor
      ..onShowMore = onShowMore;
  }
}
