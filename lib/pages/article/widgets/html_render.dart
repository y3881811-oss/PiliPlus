import 'package:PiliPlus/common/assets.dart';
import 'package:PiliPlus/common/widgets/image_viewer/hero.dart';
import 'package:PiliPlus/models/common/image_preview_type.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/utils/extension/num_ext.dart';
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_html/flutter_html.dart';
import 'package:html/dom.dart' as dom;
import 'package:material_ui/material_ui.dart';

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
final _heightRegex = RegExp(r'max-height:(\d+)px');

>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
final _heightRegex = RegExp(r'max-height:(\d+)px');

>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
final _heightRegex = RegExp(r'max-height:(\d+)px');

>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
Widget htmlRender({
  required BuildContext context,
  dom.Element? element,
  String? html,
  int? imgCount,
  List<String>? imgList,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  required double maxWidth,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
}) {
  // if (kDebugMode) debugPrint('htmlRender');
  final extensions = [
    TagExtension(
      tagsToExtend: <String>{'img'},
      builder: (ExtensionContext extensionContext) {
        try {
          final Map<String, dynamic> attributes = extensionContext.attributes;
          final List<dynamic> key = attributes.keys.toList();
          String imgUrl = key.contains('src')
              ? attributes['src'] as String
              : attributes['data-src'] as String;
          imgUrl = imgUrl.contains('@') ? imgUrl.split('@').first : imgUrl;
          final bool isEmote = imgUrl.contains('/emote/');
          final bool isMall = imgUrl.contains('/mall/');
          if (isMall) {
            return const SizedBox.shrink();
          }

          String? clazz = attributes['class'];
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          String? height = RegExp(
            r'max-height:(\d+)px',
          ).firstMatch('${attributes['style']}')?.group(1);
          if (clazz?.contains('cut-off') == true || height != null) {
            return CachedNetworkImage(
              width: maxWidth,
              gaplessPlayback: true,
              memCacheWidth: maxWidth.cacheSize(context),
              height: height != null ? double.parse(height) : null,
              imageUrl: ImageUtils.thumbnailUrl(imgUrl),
              fit: BoxFit.contain,
              placeholder: (_, _) => const SizedBox.shrink(),
            );
          }
          final width = isEmote ? 22.0 : maxWidth;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          String? height = _heightRegex
              .firstMatch('${attributes['style']}')
              ?.group(1);
          if (clazz?.contains('cut-off') == true || height != null) {
            return CachedNetworkImage(
              gaplessPlayback: true,
              height: height != null ? double.parse(height) : null,
              imageUrl: ImageUtils.thumbnailUrl(imgUrl),
              fit: .contain,
            );
          }
          if (isEmote) {
            const size = 22.0;
            return CachedNetworkImage(
              width: size,
              height: size,
              gaplessPlayback: true,
              imageUrl: ImageUtils.thumbnailUrl(imgUrl, quality: 60),
              fadeInDuration: const Duration(milliseconds: 120),
              fadeOutDuration: const Duration(milliseconds: 120),
              placeholder: (context, url) => Image.asset(Assets.loading),
            );
          }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          return GestureDetector(
            onTap: () => PageUtils.imageView(
              imgList: [SourceModel(url: imgUrl)],
              quality: 60,
            ),
            child: fromHero(
              tag: imgUrl,
              child: CachedNetworkImage(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                width: width,
                gaplessPlayback: true,
                height: isEmote ? 22.0 : null,
                memCacheWidth: width.cacheSize(context),
                imageUrl: ImageUtils.thumbnailUrl(imgUrl, 60),
=======
                gaplessPlayback: true,
                imageUrl: ImageUtils.thumbnailUrl(imgUrl, quality: 60),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                gaplessPlayback: true,
                imageUrl: ImageUtils.thumbnailUrl(imgUrl, quality: 60),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                gaplessPlayback: true,
                imageUrl: ImageUtils.thumbnailUrl(imgUrl, quality: 60),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                fadeInDuration: const Duration(milliseconds: 120),
                fadeOutDuration: const Duration(milliseconds: 120),
                placeholder: (context, url) => Image.asset(Assets.loading),
              ),
            ),
          );
        } catch (err) {
          if (kDebugMode) debugPrint('错误的HTML: $element');
          return const SizedBox.shrink();
        }
      },
    ),
  ];
  final style = {
    'html': Style(
      fontSize: FontSize(16),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      lineHeight: LineHeight.percent(160),
      letterSpacing: 0.3,
    ),
    'body': Style(margin: Margins.zero, padding: HtmlPaddings.zero),
    'a': Style(
      color: Theme.of(context).colorScheme.primary,
      textDecoration: TextDecoration.none,
    ),
    'br': Style(
      lineHeight: LineHeight.percent(-1),
    ),
    'p': Style(
      margin: Margins.only(bottom: 4),
    ),
    'span': Style(
      fontSize: FontSize.large,
      height: Height(1.8),
    ),
    'div': Style(height: Height.auto()),
    'li > p': Style(
      display: Display.inline,
    ),
    'li': Style(
      padding: HtmlPaddings.only(bottom: 4),
      textAlign: TextAlign.justify,
    ),
    'img': Style(margin: Margins.only(top: 4, bottom: 4)),
    'h1,h2': Style(
      fontSize: FontSize.xLarge,
      fontWeight: FontWeight.bold,
      margin: Margins.only(bottom: 8),
    ),
    'h3,h4,h5': Style(
      fontSize: FontSize(16),
      fontWeight: FontWeight.bold,
      margin: Margins.only(bottom: 4),
    ),
    'figcaption': Style(
      fontSize: FontSize.large,
      textAlign: TextAlign.center,
    ),
    'strong': Style(fontWeight: FontWeight.bold),
    'figure': Style(
      margin: Margins.zero,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      lineHeight: .percent(160),
      letterSpacing: 0.3,
    ),
    'body': Style(margin: .zero, padding: .zero),
    'a': Style(
      color: ColorScheme.of(context).primary,
      textDecoration: .none,
    ),
    'br': Style(
      lineHeight: .percent(-1),
    ),
    'p': Style(
      margin: .only(bottom: 4),
    ),
    'span': Style(
      fontSize: .large,
      height: Height(1.8),
    ),
    'div': Style(height: .auto()),
    'li > p': Style(
      display: .inline,
    ),
    'li': Style(
      padding: .only(bottom: 4),
      textAlign: .justify,
    ),
    'img': Style(margin: .only(top: 4, bottom: 4)),
    'h1,h2': Style(
      fontSize: .xLarge,
      fontWeight: .bold,
      margin: .only(bottom: 8),
    ),
    'h3,h4,h5': Style(
      fontSize: FontSize(16),
      fontWeight: .bold,
      margin: .only(bottom: 4),
    ),
    'figcaption': Style(
      fontSize: .large,
      textAlign: .center,
    ),
    'strong': Style(fontWeight: .bold),
    'figure': Style(
      margin: .zero,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    ),
  };
  return element != null
      ? Html.fromElement(
          documentElement: element,
          extensions: extensions,
          style: style,
        )
      : Html(
          data: html,
          extensions: extensions,
          style: style,
        );
}
