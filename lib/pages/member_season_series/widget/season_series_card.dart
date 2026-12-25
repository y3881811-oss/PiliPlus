import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/badge.dart';
import 'package:PiliPlus/common/widgets/image/image_save.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/models_new/space/space_season_series/season.dart';
import 'package:PiliPlus/utils/date_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:material_ui/material_ui.dart';

class SeasonSeriesCard extends StatelessWidget {
  const SeasonSeriesCard({
    super.key,
    required this.item,
    required this.onTap,
  });
  final SpaceSsModel item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    void onLongPress() => imageSaveDialog(
      title: item.meta!.name,
      cover: item.meta!.cover,
    );
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onLongPress: onLongPress,
        onSecondaryTap: PlatformUtils.isMobile ? null : onLongPress,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Style.safeSpace,
            vertical: 5,
          ),
          child: Row(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: Style.aspectRatio,
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints boxConstraints) {
                    final double maxWidth = boxConstraints.maxWidth;
                    final double maxHeight = boxConstraints.maxHeight;
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        NetworkImgLayer(
                          src: item.meta!.cover,
                          width: maxWidth,
                          height: maxHeight,
                        ),
                        PBadge(
                          text:
                              '${item.meta!.seasonId != null ? '合集' : '列表'}: ${item.meta!.total}',
                          bottom: 6.0,
                          right: 6.0,
                        ),
                      ],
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
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  NetworkImgLayer(
                    width: 160,
                    height: 100,
                    src: item.meta!.cover,
                  ),
                  PBadge(
                    text:
                        '${item.meta!.seasonId != null ? '合集' : '列表'}: ${item.meta!.total}',
                    bottom: 6.0,
                    right: 6.0,
                  ),
                ],
              ),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              content(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget content(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.meta!.name!,
            textAlign: TextAlign.start,
            style: TextStyle(
              fontSize: theme.textTheme.bodyMedium!.fontSize,
              height: 1.42,
              letterSpacing: 0.3,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Text(
            DateFormatUtils.dateFormat(item.meta!.ptime),
            maxLines: 1,
            style: TextStyle(
              fontSize: 12,
              height: 1,
              color: theme.colorScheme.outline,
              overflow: TextOverflow.clip,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
