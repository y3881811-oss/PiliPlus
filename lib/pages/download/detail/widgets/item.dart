<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'dart:async';
import 'dart:io';
=======
import 'dart:async' show Timer;
import 'dart:io' show File;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'dart:async' show Timer;
import 'dart:io' show File;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'dart:async' show Timer;
import 'dart:io' show File;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/badge.dart';
import 'package:PiliPlus/common/widgets/dialog/dialog.dart';
import 'package:PiliPlus/common/widgets/dialog/simple_dialog_option.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/progress_bar/video_progress_indicator.dart';
import 'package:PiliPlus/common/widgets/select_mask.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/models/common/badge_type.dart';
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/models/common/sponsor_block/segment_type.dart';
import 'package:PiliPlus/models/common/video/source_type.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/pages/common/multi_select/base.dart';
import 'package:PiliPlus/pages/download/downloading/view.dart';
import 'package:PiliPlus/services/download/download_service.dart';
import 'package:PiliPlus/utils/duration_utils.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/path_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;

class DetailItem extends StatelessWidget {
  const DetailItem({
    super.key,
    required this.entry,
    this.progress,
    required this.downloadService,
    this.onDelete,
    required this.showTitle,
    this.isCurr = false,
    //
    required this.controller,
    this.checked,
    this.onSelect,
  });

  final BiliDownloadEntryInfo entry;
  final ChangeNotifier? progress;
  final DownloadService downloadService;
  final VoidCallback? onDelete;
  final bool showTitle;
  final bool isCurr;
  //
  final MultiSelectBase controller;
  final bool? checked;
  final ValueChanged<BiliDownloadEntryInfo>? onSelect;

  void showSegmentsDetail(BuildContext context) => showDialog(
    context: context,
    builder: (context) => SimpleDialog(
      clipBehavior: .hardEdge,
      contentPadding: const .symmetric(vertical: 10),
      children: entry.segments!
          .map(
            (item) => ListTile(
              dense: true,
              title: Text(SegmentType.values.byName(item.category).title),
              contentPadding: const .only(left: 16, right: 8),
              subtitle: Text(
                '${DurationUtils.formatDuration(item.segment.first / 1000)} 至 ${DurationUtils.formatDuration(item.segment[1] / 1000)}',
                style: const TextStyle(fontSize: 13),
              ),
            ),
          )
          .toList(),
    ),
  );

  Future<void> _onUpdate(Future<bool> Function() onUpdate) async {
    Get.back();
    final res = await onUpdate();
    if (res) {
      SmartDialog.showToast('更新成功');
    } else {
      SmartDialog.showToast('更新失败');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final outline = theme.colorScheme.outline;
    final cid = entry.source?.cid ?? entry.pageData?.cid;
    final canDel = onDelete != null;
    final enableMultiSelect = controller.enableMultiSelect.value;
    void onLongPress() => canDel && !enableMultiSelect
        ? showDialog(
            context: context,
            builder: (context) => SimpleDialog(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              clipBehavior: Clip.hardEdge,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
=======
              clipBehavior: .hardEdge,
              contentPadding: const .symmetric(vertical: 12),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
              clipBehavior: .hardEdge,
              contentPadding: const .symmetric(vertical: 12),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              clipBehavior: .hardEdge,
              contentPadding: const .symmetric(vertical: 12),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              children: [
                DialogOption(
                  onPressed: () {
                    Get.back();
                    showConfirmDialog(
                      context: context,
                      title: const Text('确定删除该视频？'),
                      onConfirm: onDelete,
                    );
                  },
                  child: const Text('删除'),
                ),
                DialogOption(
                  onPressed: () => _onUpdate(
                    () => downloadService.downloadDanmaku(
                      entry: entry,
                      isUpdate: true,
                    ),
                  ),
                  child: const Text('更新弹幕'),
                ),
                if (entry.segments != null)
                  DialogOption(
                    onPressed: () {
                      Get.back();
                      showSegmentsDetail(context);
                    },
                    child: const Text('空降片段'),
                  ),
                if (entry.isCompleted) ...[
                  if (entry.ep != null)
                    DialogOption(
                      onPressed: () => _onUpdate(
                        () => downloadService.updatePgcSegmentsAndVolume(entry),
                      ),
                      child: const Text('更新空降、音量均衡'),
                    )
                  else ...[
                    DialogOption(
                      onPressed: () => _onUpdate(
                        () => downloadService.updateUgcSeasonInfo(
                          entry,
                          refresh: true,
                        ),
                      ),
                      child: const Text('更新合集信息'),
                    ),
                    DialogOption(
                      onPressed: () => _onUpdate(
                        () => downloadService.updateUgcSegments(entry),
                      ),
                      child: const Text('更新空降片段'),
                    ),
                    DialogOption(
                      onPressed: () => _onUpdate(
                        () => downloadService.updateUgcVolume(entry),
                      ),
                      child: const Text('更新音量均衡'),
                    ),
                  ],
                  DialogOption(
                    onPressed: () =>
                        _onUpdate(() => downloadService.updatePlayInfo(entry)),
                    child: const Text('更新字幕、分段信息'),
                  ),
                ],
              ],
            ),
          )
        : null;

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return Material(
      type: MaterialType.transparency,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final coverUri = File(
      path.join(entry.entryDirPath, PathUtils.coverName),
    );

    final Widget cover;
    double? cacheWidth, cacheHeight;
    if (entry.pageData?.isCacheWidth ?? false) {
      cacheWidth = 160;
    } else {
      cacheHeight = 110;
    }
    if (coverUri.existsSync()) {
      cover = ClipRRect(
        borderRadius: Style.mdRadius,
        child: Image.file(
          coverUri,
          width: 160,
          height: 100,
          fit: .cover,
          gaplessPlayback: true,
          cacheWidth: cacheWidth?.cacheSize(context),
          cacheHeight: cacheHeight?.cacheSize(context),
        ),
      );
    } else {
      cover = NetworkImgLayer(
        src: entry.cover,
        width: 160,
        height: 100,
        isCacheWidth: entry.pageData?.isCacheWidth ?? true,
      );
    }

    return Material(
      type: .transparency,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      child: InkWell(
        onTap: () async {
          if (!canDel) {
            Get.to(const DownloadingPage());
            return;
          }
          if (enableMultiSelect) {
            (onSelect ?? controller.onSelect).call(entry);
            return;
          }
          if (entry.isCompleted) {
<<<<<<< HEAD
=======
            if (entry.audioOnly) {
              entry.toAudioPage();
              return;
            }
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            await PageUtils.toVideoPage(
              aid: entry.avid,
              cid: cid!,
              cover: entry.cover,
              title: entry.showTitle,
<<<<<<< HEAD
              isVertical: entry.pageData?.isVertical ?? false,
              extraArguments: {
                'sourceType': SourceType.file,
                'entry': entry,
<<<<<<< HEAD
<<<<<<< HEAD
                'dirPath': entry.entryDirPath,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              dimension: entry.pageData?.dimension,
              extraArguments: {
                'sourceType': SourceType.file,
                'entry': entry,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              },
            );
            if (context.mounted) {
              Timer(const Duration(milliseconds: 400), () {
                if (context.mounted) {
                  // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
                  progress?.notifyListeners();
                }
              });
            }
          } else {
            final curDownload = downloadService.curDownload.value;
            if (curDownload != null &&
                curDownload.cid == cid &&
                curDownload.status.isDownloading) {
              downloadService.cancelDownload(
                isDelete: false,
                downloadNext: false,
              );
            } else {
              downloadService.queueDownload(entry);
            }
          }
        },
        onLongPress: onLongPress,
        onSecondaryTap: PlatformUtils.isMobile ? null : onLongPress,
        child: Padding(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          padding: const EdgeInsets.symmetric(
            horizontal: Style.safeSpace,
            vertical: 5,
          ),
=======
          padding: const .symmetric(horizontal: Style.safeSpace, vertical: 5),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
          padding: const .symmetric(horizontal: Style.safeSpace, vertical: 5),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          padding: const .symmetric(horizontal: Style.safeSpace, vertical: 5),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          child: Row(
            spacing: 10,
            children: [
              Stack(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                clipBehavior: Clip.none,
                children: [
                  AspectRatio(
                    aspectRatio: Style.aspectRatio,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final cover = File(
                          path.join(entry.entryDirPath, PathUtils.coverName),
                        );
                        final maxWidth = constraints.maxWidth;
                        final maxHeight = constraints.maxHeight;
                        int? cacheWidth, cacheHeight;
                        if (entry.pageData?.cacheWidth ?? false) {
                          cacheWidth = maxWidth.cacheSize(context);
                        } else {
                          cacheHeight = maxHeight.cacheSize(context);
                        }
                        return cover.existsSync()
                            ? ClipRRect(
                                borderRadius: Style.mdRadius,
                                child: Image.file(
                                  cover,
                                  width: maxWidth,
                                  height: maxHeight,
                                  fit: BoxFit.cover,
                                  cacheWidth: cacheWidth,
                                  cacheHeight: cacheHeight,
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
                                width: maxWidth,
                                height: maxHeight,
                                cacheWidth: entry.pageData?.cacheWidth,
                              );
                      },
                    ),
                  ),
=======
                clipBehavior: .none,
                children: [
                  cover,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                clipBehavior: .none,
                children: [
                  cover,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                clipBehavior: .none,
                children: [
                  cover,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  entry.qaBadge,
                  if (progress != null)
                    ListenableBuilder(
                      listenable: progress!,
                      builder: (_, _) {
                        final progress = GStorage.watchProgress.get(
                          cid.toString(),
                        );
                        if (progress != null) {
                          return Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Column(
                              crossAxisAlignment: .end,
                              children: [
                                Padding(
                                  padding: const .only(right: 6, bottom: 3),
                                  child: PBadge(
                                    isStack: false,
                                    text: progress >= entry.totalTimeMilli - 400
                                        ? '已看完'
                                        : '${DurationUtils.formatDuration(
                                                progress ~/ 1000,
                                              )}/'
                                              '${DurationUtils.formatDuration(
                                                entry.totalTimeMilli ~/ 1000,
                                              )}',
                                    type: .gray,
                                  ),
                                ),
                                VideoProgressIndicator(
                                  color: theme.colorScheme.primary,
                                  backgroundColor:
                                      theme.colorScheme.secondaryContainer,
                                  progress: progress / entry.totalTimeMilli,
                                ),
                              ],
                            ),
                          );
                        }
                        return PBadge(
                          text: DurationUtils.formatDuration(
                            entry.totalTimeMilli ~/ 1000,
                          ),
                          right: 6.0,
                          bottom: 7.0,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                          type: PBadgeType.gray,
=======
                          type: .gray,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                          type: .gray,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                          type: .gray,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                        );
                      },
                    )
                  else if (entry.totalTimeMilli != 0)
                    PBadge(
                      text: DurationUtils.formatDuration(
                        entry.totalTimeMilli ~/ 1000,
                      ),
                      right: 6,
                      bottom: 7,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                      type: PBadgeType.gray,
=======
                      type: .gray,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                      type: .gray,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                      type: .gray,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                    ),
                  Positioned.fill(
                    child: selectMask(
                      theme.colorScheme,
                      checked ?? entry.checked,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Stack(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          showTitle ? entry.title : entry.showTitle,
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: theme.textTheme.bodyMedium!.fontSize,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  clipBehavior: .none,
                  children: [
                    Column(
                      spacing: 5,
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          showTitle ? entry.title : entry.showTitle,
                          textAlign: .start,
                          style: const TextStyle(
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                            height: 1.42,
                            letterSpacing: 0.3,
                          ),
                          maxLines: showTitle
                              ? entry.ep != null
                                    ? 1
                                    : 2
                              : 2,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                          overflow: TextOverflow.ellipsis,
=======
                          overflow: .ellipsis,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                          overflow: .ellipsis,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                          overflow: .ellipsis,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                        ),
                        if (showTitle) ...[
                          if (entry.pageData?.part case final part?)
                            if (part != entry.title)
                              Text(
                                part,
                                maxLines: 1,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                                overflow: TextOverflow.ellipsis,
=======
                                overflow: .ellipsis,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                                overflow: .ellipsis,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                                overflow: .ellipsis,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                                style: TextStyle(
                                  fontSize: 12,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                          if (entry.ep?.showTitle case final showTitle?)
                            Text(
                              showTitle,
                              maxLines: 2,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                              overflow: TextOverflow.ellipsis,
=======
                              overflow: .ellipsis,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                              overflow: .ellipsis,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                              overflow: .ellipsis,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ],
                    ),
                    if (entry.isCompleted) ...[
                      Positioned(
                        left: 0,
                        bottom: 0,
                        child: Text(
                          '${entry.totalBytes.formatSize}${entry.ownerName != null ? '  ${entry.ownerName}' : ''}',
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.6,
                            color: outline,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: entry.moreBtn(theme.colorScheme),
                      ),
                    ] else
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: isCurr
                            ? RepaintBoundary(
                                child: Obx(
                                  () {
                                    final curDownload =
                                        downloadService.curDownload.value;
                                    if (curDownload != null) {
                                      final status = curDownload.status;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                                      final color =
                                          status != DownloadStatus.pause
=======
                                      final color = status != .pause
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                                      final color = status != .pause
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                                      final color = status != .pause
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                                          ? theme.colorScheme.primary
                                          : theme.colorScheme.outline;
                                      return progressWidget(
                                        statusMsg: status.message,
                                        progressStr:
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                                            status ==
                                                    DownloadStatus
                                                        .downloading ||
                                                status == DownloadStatus.pause
=======
                                            status == .downloading ||
                                                status == .pause
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                                            status == .downloading ||
                                                status == .pause
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                                            status == .downloading ||
                                                status == .pause
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                                            ? '${curDownload.downloadedBytes.formatSize}/${curDownload.totalBytes.formatSize}'
                                            : '',
                                        progress: curDownload.totalBytes == 0
                                            ? 0
                                            : curDownload.downloadedBytes /
                                                  curDownload.totalBytes,
                                        color: color,
                                        highlightColor: theme.highlightColor,
                                      );
                                    }
                                    return entryProgress(theme);
                                  },
                                ),
                              )
                            : entryProgress(theme),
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

  Widget entryProgress(ThemeData theme) => progressWidget(
    statusMsg: entry.status.message,
    progressStr: entry.totalBytes == 0
        ? ''
        : '${entry.downloadedBytes.formatSize}/${entry.totalBytes.formatSize}',
    progress: entry.totalBytes == 0
        ? 0
        : entry.downloadedBytes / entry.totalBytes,
    color: theme.colorScheme.outline,
    highlightColor: theme.highlightColor,
  );

  Widget progressWidget({
    required String statusMsg,
    required String progressStr,
    required double progress,
    required Color color,
    required Color highlightColor,
  }) {
    return Column(
      spacing: 6,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      mainAxisSize: .min,
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          children: [
            Text(
              statusMsg,
              style: TextStyle(
                fontSize: 12,
                height: 1,
                color: color,
              ),
            ),
            Text(
              progressStr,
              style: TextStyle(
                fontSize: 12,
                height: 1,
                color: color,
              ),
            ),
          ],
        ),
        LinearProgressIndicator(
          // ignore: deprecated_member_use
          year2023: true,
          minHeight: 2.5,
          borderRadius: Style.mdRadius,
          color: color,
          backgroundColor: highlightColor,
          value: progress,
        ),
      ],
    );
  }
}
