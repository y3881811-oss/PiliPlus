import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/stat/stat.dart';
import 'package:PiliPlus/grpc/bilibili/app/dynamic/v2.pb.dart'
    show OpusFlowItem;
import 'package:PiliPlus/models/common/stat_type.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:flutter/foundation.dart' show clampDouble;
import 'package:material_ui/material_ui.dart';

class SpaceOpusItemGrpc extends StatelessWidget {
  const SpaceOpusItemGrpc({
    super.key,
    required this.item,
  });

  final OpusFlowItem item;

  @override
  Widget build(BuildContext context) {
    final flowItemOpus = item.flowItemOpus;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final hasPic = flowItemOpus.hasCoverPic();
    final coverPic = hasPic ? flowItemOpus.coverPic : null;
    final hasExtend = item.hasExtend();
    final extend = hasExtend ? item.extend : null;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final hasExtend = item.hasExtend();
    final extend = hasExtend ? item.extend : null;

    final Widget? cover;
    final hasPic = flowItemOpus.hasCoverPic();
    if (hasPic) {
      final coverPic = flowItemOpus.coverPic;
      final double aspectRatio;
      final Alignment alignment;
      if (coverPic.hasWidth() && coverPic.hasHeight()) {
        aspectRatio = clampDouble(
          coverPic.width.toInt() / coverPic.height.toInt(),
          0.37,
          1.47,
        );
        alignment = aspectRatio >= Style.imgMaxRatio ? .topCenter : .center;
      } else {
        aspectRatio = 1;
        alignment = .center;
      }
      cover = Stack(
        children: [
          AspectRatio(
            aspectRatio: aspectRatio,
            child: NetworkImgLayer.adaptive(
              quality: 60,
              src: coverPic.src,
              alignment: alignment,
              borderRadius: const .vertical(top: .circular(6)),
            ),
          ),
          Positioned(
            left: 0,
            bottom: 0,
            right: 0,
            child: Container(
              padding: const .only(left: 8, top: 8, bottom: 4),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: .bottomCenter,
                  end: .topCenter,
                  colors: [Colors.black54, Colors.transparent],
                ),
              ),
              child: StatWidget(
                type: StatType.like,
                value: flowItemOpus.bottomLeftText2.text,
                color: Colors.white,
              ),
            ),
          ),
        ],
      );
    } else {
      cover = null;
    }

<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return Card(
      shape: const RoundedRectangleBorder(borderRadius: Style.borderRadius6),
      child: InkWell(
        onTap: () => PageUtils.pushDynFromId(id: item.oid.toString()),
        borderRadius: Style.borderRadius6,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            if (hasPic)
              Stack(
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final double height;
                      final bool isLongPic;
                      if (coverPic!.hasWidth() && coverPic.hasHeight()) {
                        final ratio = clampDouble(
                          coverPic.height.toInt() / coverPic.width.toInt(),
                          0.68,
                          2.7,
                        );
                        isLongPic = ratio >= Style.imgMaxRatio;
                        height = constraints.maxWidth * ratio;
                      } else {
                        isLongPic = false;
                        height = constraints.maxWidth;
                      }
                      return NetworkImgLayer(
                        width: constraints.maxWidth,
                        height: height,
                        src: coverPic.src,
                        borderRadius: const .vertical(top: .circular(6)),
                        quality: 60,
                        alignment: isLongPic ? .topCenter : .center,
                      );
                    },
                  ),
                  Positioned(
                    left: 0,
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const .only(left: 8, top: 8, bottom: 4),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: .bottomCenter,
                          end: .topCenter,
                          colors: [Colors.black54, Colors.transparent],
                        ),
                      ),
                      child: StatWidget(
                        type: StatType.like,
                        value: flowItemOpus.bottomLeftText2.text,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
=======
            ?cover,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            ?cover,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            ?cover,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            if (hasExtend)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 10,
                ),
                child: Text(
                  extend!.origDesc.map((e) => e.text).join(),
                  maxLines: hasPic ? 4 : 6,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            if (!hasPic)
              Padding(
                padding: const EdgeInsets.only(left: 8, bottom: 8, right: 8),
                child: StatWidget(
                  type: StatType.like,
                  value: flowItemOpus.bottomLeftText2.text,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
