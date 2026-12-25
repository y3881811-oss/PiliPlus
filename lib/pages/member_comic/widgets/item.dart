import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/image/image_save.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/models_new/space/space_archive/item.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class MemberComicItem extends StatelessWidget {
  const MemberComicItem(this.item, {super.key});

  final SpaceArchiveItem item;

  void onLongPress() => showPgcCover(title: item.title, cover: item.cover);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    late final style = TextStyle(
      fontSize: 13,
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: () {
          Get.toNamed(
            '/webview',
            parameters: {
              'url': 'https://manga.bilibili.com/detail/mc${item.param}',
            },
          );
        },
        onLongPress: onLongPress,
        onSecondaryTap: PlatformUtils.isMobile ? null : onLongPress,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Style.safeSpace,
            vertical: 5,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: Style.aspectRatio3x4,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                child: LayoutBuilder(
                  builder:
                      (BuildContext context, BoxConstraints boxConstraints) {
                        return NetworkImgLayer(
                          src: item.cover,
                          width: boxConstraints.maxWidth,
                          height: boxConstraints.maxHeight,
                          borderRadius: const BorderRadius.all(
                            Radius.circular(4),
                          ),
                        );
                      },
=======
                child: NetworkImgLayer.adaptive(
                  src: item.cover,
                  borderRadius: const .all(.circular(4)),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                child: NetworkImgLayer.adaptive(
                  src: item.cover,
                  borderRadius: const .all(.circular(4)),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                child: NetworkImgLayer.adaptive(
                  src: item.cover,
                  borderRadius: const .all(.circular(4)),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title),
                    if (item.styles != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        item.styles!,
                        style: style,
                      ),
                    ],
                    if (item.label != null) ...[
                      Text(
                        item.label!,
                        style: style,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
