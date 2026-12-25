<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'dart:io';
=======
import 'dart:async' show StreamSubscription;
import 'dart:io' show File;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'dart:async' show StreamSubscription;
import 'dart:io' show File;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'dart:async' show StreamSubscription;
import 'dart:io' show File;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/badge.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/pages/video/introduction/local/controller.dart';
import 'package:PiliPlus/utils/duration_utils.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/utils/extension/get_ext.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/utils/extension/get_ext.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/utils/extension/get_ext.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:PiliPlus/utils/path_utils.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;

class LocalIntroPanel extends StatefulWidget {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  const LocalIntroPanel({super.key, required this.heroTag});

  final String heroTag;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  const LocalIntroPanel({
    super.key,
    this.dismissOnChanged = false,
  });

  final bool dismissOnChanged;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  State<LocalIntroPanel> createState() => _LocalIntroPanelState();
}

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
class _LocalIntroPanelState extends State<LocalIntroPanel>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  late final _controller = Get.find<LocalIntroController>(tag: widget.heroTag);

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    return Obx(() {
      final currIndex = _controller.index.value;
      return SliverFixedExtentList.builder(
        itemCount: _controller.list.length,
        itemBuilder: (context, index) {
          final item = _controller.list[index];
          return _buildItem(theme, currIndex == index, index, item);
        },
        itemExtent: 112,
      );
    });
  }

  Widget _buildItem(
    ThemeData theme,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
class _LocalIntroPanelState extends State<LocalIntroPanel> {
  late final LocalIntroController _controller;
  late final StreamSubscription _listener;

  late ColorScheme colorScheme;

  @override
  void initState() {
    super.initState();
    _controller = Get.putOrFind(
      LocalIntroController.new,
      tag: Get.arguments['heroTag'],
    );
    _listener = _controller.index.listen((_) => setState(() {}));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colorScheme = ColorScheme.of(context);
  }

  @override
  void dispose() {
    _listener.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currIndex = _controller.index.value;
    return SliverFixedExtentList.builder(
      itemExtent: 112,
      itemCount: _controller.list.length,
      itemBuilder: (context, index) {
        final item = _controller.list[index];
        return _buildItem(currIndex == index, index, item);
      },
    );
  }

  Widget _buildItem(
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    bool isCurr,
    int index,
    BiliDownloadEntryInfo entry,
  ) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final outline = theme.colorScheme.outline;
    final cover = File(path.join(entry.entryDirPath, PathUtils.coverName));
    final cacheWidth = entry.pageData?.cacheWidth ?? false;
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: SizedBox(
        height: 110,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: () {
              if (isCurr) {
                return;
              }
              _controller.playIndex(index, entry: entry);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Style.safeSpace,
                vertical: 5,
              ),
              child: Row(
                spacing: 10,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      cover.existsSync()
                          ? ClipRRect(
                              borderRadius: Style.mdRadius,
                              child: Image.file(
                                cover,
                                width: 160,
                                height: 100,
                                fit: BoxFit.cover,
                                cacheWidth: cacheWidth
                                    ? 160.cacheSize(context)
                                    : null,
                                cacheHeight: cacheWidth
                                    ? null
                                    : 100.cacheSize(context),
                                colorBlendMode: NetworkImgLayer.reduce
                                    ? BlendMode.modulate
                                    : null,
                                color: NetworkImgLayer.reduce
                                    ? NetworkImgLayer.reduceLuxColor
                                    : null,
                              ),
                            )
                          : NetworkImgLayer(
                              src: entry.cover,
                              width: 160,
                              height: 100,
                            ),
                      PBadge(
                        text: DurationUtils.formatDuration(
                          entry.totalTimeMilli ~/ 1000,
                        ),
                        right: 6.0,
                        bottom: 6.0,
                        type: .gray,
                      ),
                      entry.qaBadge,
                    ],
                  ),
                  Expanded(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Column(
                          spacing: 5,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              entry.title,
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                fontSize: theme.textTheme.bodyMedium!.fontSize,
                                height: 1.42,
                                letterSpacing: 0.3,
                                color: isCurr
                                    ? theme.colorScheme.primary
                                    : null,
                                fontWeight: isCurr ? FontWeight.bold : null,
                              ),
                              maxLines: entry.ep != null ? 1 : 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (entry.pageData?.part case final part?)
                              if (part != entry.title)
                                Text(
                                  part,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                            if (entry.ep?.showTitle case final showTitle?)
                              Text(
                                showTitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                        if (entry.ownerName case final ownerName?)
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: Text(
                              ownerName,
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 12,
                                height: 1,
                                color: outline,
                              ),
                            ),
                          ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: entry.moreBtn(theme.colorScheme),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final outline = colorScheme.outline;
    final cover = File(path.join(entry.entryDirPath, PathUtils.coverName));
    final cacheWidth = entry.pageData?.isCacheWidth ?? false;
    return Padding(
      padding: const .only(bottom: 2),
      child: Material(
        type: .transparency,
        child: InkWell(
          onTap: () {
            if (isCurr) return;
            if (widget.dismissOnChanged) Get.back();
            _controller.playIndex(index, entry: entry);
          },
          child: Padding(
            padding: const .symmetric(
              horizontal: Style.safeSpace,
              vertical: 5,
            ),
            child: Row(
              spacing: 10,
              children: [
                Stack(
                  clipBehavior: .none,
                  children: [
                    cover.existsSync()
                        ? ClipRRect(
                            borderRadius: Style.mdRadius,
                            child: Image.file(
                              cover,
                              width: 160,
                              height: 100,
                              fit: .cover,
                              cacheWidth: cacheWidth
                                  ? 160.cacheSize(context)
                                  : null,
                              cacheHeight: cacheWidth
                                  ? null
                                  : 110.cacheSize(context),
                            ),
                          )
                        : NetworkImgLayer(
                            src: entry.cover,
                            width: 160,
                            height: 100,
                          ),
                    PBadge(
                      text: DurationUtils.formatDuration(
                        entry.totalTimeMilli ~/ 1000,
                      ),
                      right: 6.0,
                      bottom: 6.0,
                      type: .gray,
                    ),
                    entry.qaBadge,
                  ],
                ),
                Expanded(
                  child: Stack(
                    clipBehavior: .none,
                    children: [
                      Column(
                        spacing: 5,
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            entry.title,
                            textAlign: .start,
                            style: TextStyle(
                              height: 1.42,
                              letterSpacing: 0.3,
                              color: isCurr ? colorScheme.primary : null,
                              fontWeight: isCurr ? .bold : null,
                            ),
                            maxLines: entry.ep != null ? 1 : 2,
                            overflow: .ellipsis,
                          ),
                          if (entry.pageData?.part case final part?)
                            if (part != entry.title)
                              Text(
                                part,
                                maxLines: 1,
                                overflow: .ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                          if (entry.ep?.showTitle case final showTitle?)
                            Text(
                              showTitle,
                              maxLines: 2,
                              overflow: .ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                      if (entry.ownerName case final ownerName?)
                        Align(
                          alignment: .bottomLeft,
                          child: Text(
                            ownerName,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 12,
                              height: 1,
                              color: outline,
                            ),
                          ),
                        ),
                      Align(
                        alignment: .bottomRight,
                        child: entry.moreBtn(colorScheme),
                      ),
                    ],
                  ),
                ),
              ],
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            ),
          ),
        ),
      ),
    );
  }
}
