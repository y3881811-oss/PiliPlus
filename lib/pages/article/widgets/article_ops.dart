<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'dart:math' as math;

import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/models_new/article/article_view/ops.dart';
import 'package:PiliPlus/pages/article/view.dart';
import 'package:PiliPlus/common/widgets/sliver/sliver_reverse.dart';
import 'package:PiliPlus/pages/dynamics/widgets/vote.dart';
import 'package:PiliPlus/utils/app_scheme.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/sliver/sliver_reverse.dart';
import 'package:PiliPlus/models_new/article/article_view/ops.dart';
import 'package:PiliPlus/pages/article/view.dart';
import 'package:PiliPlus/pages/dynamics/widgets/vote.dart';
import 'package:PiliPlus/utils/app_scheme.dart';
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

class ArticleOpus extends StatelessWidget {
  const ArticleOpus({
    super.key,
    required this.reverse,
    required this._ops,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    required this.maxWidth,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  });

  final bool reverse;
  final List<ArticleOps>? _ops;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  final double maxWidth;
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  Widget build(BuildContext context) {
    if (_ops == null || _ops.isEmpty) {
      return const SliverToBoxAdapter();
    }

    return SliverListReverse.separated(
      reverse: reverse,
      itemCount: _ops.length,
      itemBuilder: (context, index) {
        try {
          final item = _ops[index];
          switch (item.insert) {
            case String e:
              return Text(e);
            case Insert(:final card):
              if (card != null) {
                if (card.url?.isNotEmpty == true) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  double? width = card.width == null
                      ? null
                      : math.min(maxWidth, card.width!);
                  final height = width == null || card.height == null
                      ? null
                      : width * card.height! / card.width!;
                  width ??= maxWidth;
                  return GestureDetector(
=======
                  final child = GestureDetector(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                  final child = GestureDetector(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                  final child = GestureDetector(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                    onTap: () {
                      switch (item.attributes?.clazz) {
                        case 'article-card card':
                          if (card.id != null) {
                            ArticlePage.toArticlePage(
                              id: card.id!.substring(2),
                              type: .read,
                            );
                          }
                        case 'video-card card':
                          if (card.id != null) {
                            PiliScheme.videoPush(null, card.id);
                          }
                        case 'vote-card card':
                          if (card.id != null) {
                            showVoteDialog(context, int.parse(card.id!));
                          }
                      }
                    },
                    child: ClipRRect(
                      borderRadius: Style.mdRadius,
                      child: CachedNetworkImage(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                        width: width,
                        height: height,
                        gaplessPlayback: true,
                        memCacheWidth: width.cacheSize(context),
                        imageUrl: ImageUtils.thumbnailUrl(card.url, 60),
                        placeholder: (_, _) => const SizedBox.shrink(),
                      ),
                    ),
                  );
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                        gaplessPlayback: true,
                        imageUrl: ImageUtils.thumbnailUrl(
                          card.url,
                          quality: 60,
                        ),
                      ),
                    ),
                  );
                  if (card.width != null && card.height != null) {
                    return AspectRatio(
                      aspectRatio: card.width! / card.height!,
                      child: child,
                    );
                  }
                  return child;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                }
              }
          }
          return Text(item.attributes.toString());
        } catch (e) {
          return Text(e.toString());
        }
      },
      separatorBuilder: (context, index) => const SizedBox(height: 10),
    );
  }
}
