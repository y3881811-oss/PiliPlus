import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/image/image_save.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/stat/stat.dart';
import 'package:PiliPlus/models/common/stat_type.dart';
import 'package:PiliPlus/models_new/pgc/pgc_rank/pgc_rank_item_model.dart';
import 'package:PiliPlus/utils/app_scheme.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:material_ui/material_ui.dart';

class PgcRankItem extends StatelessWidget {
  const PgcRankItem({super.key, required this.item});

  final PgcRankItemModel item;

  void onLongPress() => showPgcCover(title: item.title, cover: item.cover);

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: () {
          if (item.url != null) {
            PiliScheme.routePushFromUrl(item.url!);
          }
        },
        onLongPress: onLongPress,
        onSecondaryTap: PlatformUtils.isMobile ? null : onLongPress,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Style.safeSpace,
            vertical: 5,
          ),
          child: Row(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
            spacing: 10,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            spacing: 10,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            spacing: 10,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: Style.aspectRatio3x4,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return NetworkImgLayer(
                      width: constraints.maxWidth,
                      height: constraints.maxHeight,
                      src: item.cover,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(6),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 10),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                child: NetworkImgLayer.adaptive(
                  src: item.cover,
                  borderRadius: const .all(.circular(6)),
                ),
              ),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(item.title!),
                    ),
                    if (item.newEp?.indexShow?.isNotEmpty == true) ...[
                      Text(
                        item.newEp!.indexShow!,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 12,
                          height: 1,
                          color: Theme.of(context).colorScheme.outline,
                          overflow: TextOverflow.clip,
                        ),
                      ),
                      const SizedBox(height: 4),
                    ],
                    Row(
                      children: [
                        StatWidget(
                          type: StatType.play,
                          value: item.stat!.view,
                        ),
                        const SizedBox(width: 8),
                        StatWidget(
                          type: StatType.follow,
                          value: item.stat!.follow,
                        ),
                      ],
                    ),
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
