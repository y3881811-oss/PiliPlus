<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'dart:math' show min;
=======
import 'dart:io' show File;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'dart:io' show File;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'dart:io' show File;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

import 'package:PiliPlus/common/assets.dart';
import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/button/icon_button.dart';
import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
import 'package:PiliPlus/common/widgets/gesture/tap_gesture_recognizer.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/image_viewer/hero.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/common/widgets/modal_bottom_sheet_layout.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/common/widgets/modal_bottom_sheet_layout.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/common/widgets/modal_bottom_sheet_layout.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/widgets/progress_bar/audio_video_progress_bar.dart';
import 'package:PiliPlus/common/widgets/progress_bar/segment_progress_bar.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
import 'package:PiliPlus/common/widgets/scroll_physics.dart'
    show platformClampingPhysics;
import 'package:PiliPlus/common/widgets/selection_text.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/grpc/bilibili/app/listener/v1.pb.dart';
import 'package:PiliPlus/models/common/image_preview_type.dart';
import 'package:PiliPlus/models/common/image_type.dart';
import 'package:PiliPlus/pages/audio/controller.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
import 'package:PiliPlus/grpc/bilibili/app/listener/v1.pb.dart'
    show PlaylistSource, ListOrder, DetailItem;
import 'package:PiliPlus/models/common/image_preview_type.dart';
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart'
    show BiliDownloadEntryInfo;
import 'package:PiliPlus/pages/audio/audio_layout.dart';
import 'package:PiliPlus/pages/audio/base_controller.dart';
import 'package:PiliPlus/pages/audio/offline_controller.dart';
import 'package:PiliPlus/pages/audio/online_controller.dart';
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/pages/audio/volume_button.dart';
import 'package:PiliPlus/pages/setting/models/play_settings.dart'
    show showPlayerVolumeDialog;
import 'package:PiliPlus/pages/video/introduction/ugc/widgets/action_item.dart';
import 'package:PiliPlus/pages/video/widgets/header_control.dart'
    show HeaderControlState;
import 'package:PiliPlus/plugin/pl_player/models/play_repeat.dart';
import 'package:PiliPlus/services/shutdown_timer_service.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/utils/date_utils.dart';
import 'package:PiliPlus/utils/duration_utils.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/colors.dart';
import 'package:PiliPlus/utils/date_utils.dart';
import 'package:PiliPlus/utils/duration_utils.dart';
import 'package:PiliPlus/utils/extension/context_ext.dart';
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:PiliPlus/utils/extension/string_ext.dart';
import 'package:PiliPlus/utils/extension/theme_ext.dart';
import 'package:PiliPlus/utils/num_utils.dart';
import 'package:PiliPlus/utils/page_utils.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/utils/platform_utils.dart';
=======
import 'package:PiliPlus/utils/path_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/scroll_offset_helper.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/utils/path_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/scroll_offset_helper.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/utils/path_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/scroll_offset_helper.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:material_ui/material_ui.dart' hide DraggableScrollableSheet;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:path/path.dart' as path;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:path/path.dart' as path;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:path/path.dart' as path;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

class AudioPage extends StatefulWidget {
  const AudioPage({super.key});

  @override
  State<AudioPage> createState() => _AudioPageState();

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  static void toAudioPage({
    int? id,
    required int oid,
    List<int>? subId,
    required int itemType,
    required PlaylistSource from,
    String? heroTag,
    Duration? start,
    String? audioUrl,
    int? extraId,
  }) => Get.toNamed(
    '/audio',
    arguments: {
      'id': ?id,
      'oid': oid,
      'subId': ?subId,
      'from': from,
      'itemType': itemType,
      'heroTag': ?heroTag,
      'start': ?start,
      'audioUrl': ?audioUrl,
      'extraId': ?extraId,
    },
  );
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  static Future<void>? toAudioPage({
    int? id,
    int? oid,
    List<int>? subId,
    int? itemType,
    PlaylistSource? from,
    String? heroTag,
    Duration? start,
    String? audioUrl,
    bool? grpc,
    int? extraId,
    // offline
    bool offline = false,
    int? cid,
    int? index,
    List<BiliDownloadEntryInfo>? playlist,
  }) {
    assert(offline || (oid != null && itemType != null && from != null));
    return Get.toNamed(
      '/audio',
      arguments: {
        'id': ?id,
        'oid': ?oid,
        'subId': ?subId,
        'from': ?from,
        'itemType': ?itemType,
        'heroTag': ?heroTag,
        'start': ?start,
        'audioUrl': ?audioUrl,
        'grpc': ?grpc,
        'extraId': ?extraId,
        // offline
        'offline': offline,
        'cid': ?cid,
        'index': ?index,
        'playlist': ?playlist,
      },
    );
  }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
}

extension _ListOrderExt on ListOrder {
  String get title => const ['无序', '正序', '倒序', '随机'][value];
}

class _AudioPageState extends State<AudioPage> {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  final _controller = Get.put(
    AudioController(),
    tag: Utils.generateRandomString(8),
  );
  late bool isPortrait;
  late ColorScheme colorScheme;
  late EdgeInsets padding;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late final bool _isOnline;
  late final BaseAudioController _controller;
  late final OnlineAudioController _onlineController;
  late final OfflineAudioController _offlineController;
  late ColorScheme colorScheme;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments as Map;
    if (_isOnline = !args['offline']) {
      _controller = _onlineController = Get.put(
        OnlineAudioController(),
        tag: Utils.generateRandomString(8),
      );
    } else {
      _controller = _offlineController = Get.put(OfflineAudioController());
    }
  }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller.didChangeDependencies(context);
    colorScheme = ColorScheme.of(context);
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    isPortrait = MediaQuery.isPortraitOf(context);
    padding = MediaQuery.viewPaddingOf(context);
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  @override
  Widget build(BuildContext context) {
    return SimpleScaffold(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      appBar: AppBar(
        actions: [
          if (_controller.isUgc && _controller.enableSponsorBlock)
            Obx(() {
              if (_controller.segmentProgressList.isNotEmpty) {
                return IconButton(
                  tooltip: '片段信息',
                  onPressed: _controller.showSBDetail,
                  icon: const Icon(MdiIcons.advertisements, size: 22),
                );
              }
              return const SizedBox.shrink();
            }),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      appBar: _buildAppBar(),
      body: ViewSafeArea.horizontal(
        bottom: true,
        minLeft: 20,
        minRight: 20,
        minBottom: 30,
        child: AudioLayout(
          left: _isOnline ? _buildOnlineInfo() : _buildOfflineInfo(),
          right: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              if (_isOnline)
                Obx(() {
                  final audioItem = _onlineController.audioItem.value;
                  if (audioItem != null) {
                    return _buildActions(audioItem);
                  }
                  return const SizedBox.shrink();
                }),
              const SizedBox(height: 25),
              _buildProgressBar(),
              _buildDuration(),
              _buildControls(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return AppBar(
      actions: [
        if (_controller.isUgc && _controller.enableBlock)
          Obx(() {
            if (_controller.segmentProgressList.isNotEmpty) {
              return IconButton(
                tooltip: '片段信息',
                onPressed: _controller.showSBDetail,
                icon: const Icon(MdiIcons.advertisements, size: 22),
              );
            }
            return const SizedBox.shrink();
          }),
        if (_isOnline)
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          Builder(
            builder: (context) {
              return PopupMenuButton<ListOrder>(
                tooltip: '排序',
                icon: const Icon(Icons.sort, size: 22),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                initialValue: _controller.order,
                onSelected: (value) {
                  _controller.onChangeOrder(value);
                  (context as Element).markNeedsBuild();
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                initialValue: _onlineController.order,
                onSelected: (value) {
                  _onlineController.onChangeOrder(value);
                  context.refresh();
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                },
                itemBuilder: (context) => ListOrder.values
                    .map((e) => PopupMenuItem(value: e, child: Text(e.title)))
                    .toList(),
              );
            },
          ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          IconButton(
            tooltip: '定时关闭',
            onPressed: () => shutdownTimerService
              ..onPause ??= _controller.onPause
              ..isPlaying ??= _controller.isPlaying
              ..showScheduleExitDialog(
                context,
                isFullScreen: false,
              ),
            icon: const Icon(Icons.schedule, size: 22),
          ),
          if (_controller.isUgc)
            IconButton(
              tooltip: '更多',
              onPressed: _showMore,
              icon: const Icon(Icons.more_vert, size: 22),
            ),
          const SizedBox(width: 5),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 20 + padding.left,
          right: 20 + padding.right,
          bottom: 30 + padding.bottom,
        ),
        child: isPortrait
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildInfo(colorScheme, isPortrait)),
                  const SizedBox(height: 25),
                  _buildProgressBar(colorScheme),
                  _buildDuration(colorScheme),
                  _buildControls(),
                ],
              )
            : Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: _buildInfo(colorScheme, isPortrait),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(() {
                          final audioItem = _controller.audioItem.value;
                          if (audioItem != null) {
                            return _buildActions(audioItem);
                          }
                          return const SizedBox.shrink();
                        }),
                        const SizedBox(height: 25),
                        _buildProgressBar(colorScheme),
                        _buildDuration(colorScheme),
                        _buildControls(),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void _showPlaylist() {
    if (_controller.playlist case final playlist?) {
      final initialScrollOffset = 45.0 * _controller.index!;
      final scrollController = ScrollController(
        initialScrollOffset: initialScrollOffset,
      );
      showModalBottomSheet(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        constraints: BoxConstraints(
          maxWidth: min(640, MediaQuery.shortestSideOf(context)),
        ),
        builder: (context) {
          final colorScheme = ColorScheme.of(context);
          Widget child = CustomScrollView(
            controller: scrollController,
            physics: _controller.reachStart
                ? null
                : const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.paddingOf(context).bottom + 100,
                ),
                sliver: SliverList.builder(
                  itemCount: playlist.length,
                  itemBuilder: (_, index) {
                    if (index == playlist.length - 1) {
                      _controller.loadNext(context);
                    }
                    final isCurr = index == _controller.index;
                    final item = playlist[index];
                    if (item.parts.length > 1) {
                      final subId = _controller.subId.firstOrNull;
                      return ExpansionTile(
                        dense: true,
                        minTileHeight: 45,
                        initiallyExpanded: isCurr,
                        collapsedIconColor: isCurr ? colorScheme.primary : null,
                        iconColor: isCurr ? null : colorScheme.onSurfaceVariant,
                        title: Text(
                          item.arc.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: isCurr
                              ? TextStyle(
                                  fontSize: 14,
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                )
                              : const TextStyle(fontSize: 14),
                        ),
                        trailing: isCurr
                            ? null
                            : iconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  if (index < _controller.index!) {
                                    _controller.index -= 1;
                                  }
                                  playlist.removeAt(index);
                                  (context as Element).markNeedsBuild();
                                },
                                iconColor: colorScheme.outline,
                                size: 28,
                                iconSize: 18,
                              ),
                        children: item.parts.map((e) {
                          final isCurr = e.subId == subId;
                          return ListTile(
                            dense: true,
                            minTileHeight: 45,
                            contentPadding: const EdgeInsetsDirectional.only(
                              start: 56.0,
                              end: 24.0,
                            ),
                            onTap: () {
                              Get.back();
                              if (!isCurr) {
                                _controller.playIndex(
                                  index,
                                  subId: [e.subId],
                                );
                              }
                            },
                            title: Text.rich(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: isCurr
                                  ? TextStyle(
                                      fontSize: 14,
                                      color: colorScheme.primary,
                                      fontWeight: FontWeight.bold,
                                    )
                                  : TextStyle(
                                      fontSize: 14,
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                              TextSpan(
                                children: [
                                  if (isCurr) ...[
                                    WidgetSpan(
                                      alignment: .bottom,
                                      child: Image.asset(
                                        Assets.livingChart,
                                        width: 16,
                                        height: 16,
                                        cacheWidth: 16.cacheSize(
                                          context,
                                        ),
                                        color: colorScheme.primary,
                                      ),
                                    ),
                                    const TextSpan(text: '  '),
                                  ],
                                  TextSpan(text: e.title),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    }
                    return ListTile(
                      dense: true,
                      minTileHeight: 45,
                      onTap: () {
                        Get.back();
                        if (!isCurr) {
                          _controller.playIndex(index);
                        }
                      },
                      title: Text.rich(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        IconButton(
          tooltip: '定时关闭',
          onPressed: () => shutdownTimerService
            ..onPause ??= _controller.onPause
            ..isPlaying ??= _controller.isPlaying
            ..showScheduleExitDialog(context),
          icon: const Icon(Icons.schedule, size: 22),
        ),
        IconButton(
          tooltip: '更多',
          onPressed: _showMore,
          icon: const Icon(Icons.more_vert, size: 22),
        ),
        const SizedBox(width: 5),
      ],
    );
  }

  void _showOfflinePlaylist() {
    final playlist = _offlineController.playlist;
    if (playlist == null || playlist.isEmpty) return;
    const kTileHeight = 45.0;
    final scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final positon = scrollController.position;
      final (double offset, double remain) = calcFixedItemOffset(
        topPadding: 0,
        extent: kTileHeight,
        index: _offlineController.index!,
        itemCount: _offlineController.playlist!.length,
      );
      final adjustOffset = adjustScrollOffset(
        offset: offset,
        remain: remain,
        extent: kTileHeight,
        viewportDimension: positon.viewportDimension,
      );
      positon.jumpTo(adjustOffset);
    });
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      constraints: const BoxConstraints(),
      builder: (context) {
        final colorScheme = ColorScheme.of(context);
        Widget child = CustomScrollView(
          controller: scrollController,
          slivers: [
            ViewSliverSafeArea.bottom(
              sliver: SliverFixedExtentList.builder(
                itemExtent: kTileHeight,
                itemCount: playlist.length,
                itemBuilder: (_, index) {
                  final isCurr = index == _offlineController.index;
                  final item = playlist[index];
                  Widget? subtitle;
                  if (item.pageData?.part case final part?) {
                    if (part != item.title) {
                      subtitle = Text(
                        part,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      );
                    }
                  } else if (item.ep?.showTitle case final showTitle?) {
                    subtitle = Text(
                      showTitle,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    );
                  }
                  return ListTile(
                    dense: true,
                    minTileHeight: kTileHeight,
                    minVerticalPadding: 2,
                    onTap: () {
                      Get.back();
                      if (!isCurr) {
                        _offlineController.playIndex(index);
                      }
                    },
                    title: Text.rich(
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: isCurr
                          ? TextStyle(
                              fontSize: 14,
                              color: colorScheme.primary,
                              fontWeight: .bold,
                            )
                          : const TextStyle(fontSize: 14),
                      TextSpan(
                        children: [
                          if (isCurr) ...[
                            WidgetSpan(
                              alignment: .bottom,
                              child: Image.asset(
                                Assets.livingStatic,
                                width: 16,
                                height: 16,
                                cacheWidth: 16.cacheSize(context),
                                color: colorScheme.primary,
                              ),
                            ),
                            const TextSpan(text: '  '),
                          ],
                          TextSpan(text: item.title),
                        ],
                      ),
                    ),
                    subtitle: subtitle,
                    trailing: isCurr
                        ? null
                        : iconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              if (index < _offlineController.index!) {
                                _offlineController.index -= 1;
                              }
                              playlist.removeAt(index);
                              context.refresh();
                            },
                            iconColor: colorScheme.outline,
                            size: 28,
                            iconSize: 18,
                          ),
                  );
                },
              ),
            ),
          ],
        );
        return ModalBottomSheetLayout.all(
          child: Column(
            children: [
              InkWell(
                onTap: Get.back,
                borderRadius: Style.bottomSheetRadius,
                child: SizedBox(
                  height: 35,
                  child: Center(
                    child: Container(
                      width: 32,
                      height: 3,
                      decoration: BoxDecoration(
                        color: colorScheme.outline,
                        borderRadius: const .all(.circular(3)),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(child: child),
              Divider(
                height: 1,
                color: colorScheme.outline.withValues(alpha: 0.1),
              ),
              ViewSafeArea.bottom(
                child: InkWell(
                  onTap: Get.back,
                  child: SizedBox(
                    height: 45,
                    child: Center(
                      child: Text(
                        '关闭',
                        style: TextStyle(color: colorScheme.outline),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ).whenComplete(scrollController.dispose);
  }

  void _showOnlinePlaylist() {
    final playlist = _onlineController.playlist;
    if (playlist == null || playlist.isEmpty) return;
    const kTileHeight = 45.0;
    final scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final positon = scrollController.position;
      final currItem = playlist[_onlineController.index!];
      final (double offset, double remain) = calcFixedItemOffset(
        topPadding: 0,
        extent: kTileHeight,
        index: _onlineController.index!,
        itemCount: _onlineController.playlist!.length,
      );
      final adjustOffset = adjustScrollOffset(
        offset: offset,
        remain:
            remain +
            // expand
            (currItem.parts.length > 1
                ? currItem.parts.length * kTileHeight
                : 0),
        extent: kTileHeight,
        viewportDimension: positon.viewportDimension,
      );
      positon.jumpTo(adjustOffset);
    });
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      constraints: const BoxConstraints(),
      builder: (context) {
        final colorScheme = ColorScheme.of(context);
        Widget child = CustomScrollView(
          controller: scrollController,
          physics: _onlineController.reachStart
              ? null
              : const AlwaysScrollableScrollPhysics(),
          slivers: [
            ViewSliverSafeArea.bottom(
              sliver: SliverList.builder(
                itemCount: playlist.length,
                itemBuilder: (_, index) {
                  if (index == playlist.length - 1) {
                    _onlineController.loadNext(context);
                  }
                  final isCurr = index == _onlineController.index;
                  final item = playlist[index];
                  if (item.parts.length > 1) {
                    final subId = _onlineController.subId.firstOrNull;
                    return ExpansionTile(
                      dense: true,
                      minTileHeight: kTileHeight,
                      initiallyExpanded: isCurr,
                      collapsedIconColor: isCurr ? colorScheme.primary : null,
                      iconColor: isCurr ? null : colorScheme.onSurfaceVariant,
                      title: Text(
                        item.arc.title,
                        maxLines: 1,
                        overflow: .ellipsis,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                        style: isCurr
                            ? TextStyle(
                                fontSize: 14,
                                color: colorScheme.primary,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                                fontWeight: FontWeight.bold,
                              )
                            : const TextStyle(fontSize: 14),
                        TextSpan(
                          children: [
                            if (isCurr) ...[
                              WidgetSpan(
                                alignment: .bottom,
                                child: Image.asset(
                                  Assets.livingChart,
                                  width: 16,
                                  height: 16,
                                  cacheWidth: 16.cacheSize(
                                    context,
                                  ),
                                  color: colorScheme.primary,
                                ),
                              ),
                              const TextSpan(text: '  '),
                            ],
                            TextSpan(
                              text: item.arc.title,
                            ),
                          ],
                        ),
=======
                                fontWeight: .bold,
                              )
                            : const TextStyle(fontSize: 14),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                                fontWeight: .bold,
                              )
                            : const TextStyle(fontSize: 14),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                                fontWeight: .bold,
                              )
                            : const TextStyle(fontSize: 14),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                      ),
                      trailing: isCurr
                          ? null
                          : iconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                                if (index < _controller.index!) {
                                  _controller.index -= 1;
                                }
                                playlist.removeAt(index);
                                (context as Element).markNeedsBuild();
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                                if (index < _onlineController.index!) {
                                  _onlineController.index -= 1;
                                }
                                playlist.removeAt(index);
                                context.refresh();
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                              },
                              iconColor: colorScheme.outline,
                              size: 28,
                              iconSize: 18,
                            ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                    );
                  },
                ),
              ),
            ],
          );
          if (!_controller.reachStart) {
            child = refreshIndicator(
              onRefresh: () => _controller.loadPrev(context),
              isClampingScrollPhysics: true,
              child: child,
            );
          }
          return FractionallySizedBox(
            heightFactor:
                PlatformUtils.isMobile && !MediaQuery.isPortraitOf(context)
                ? 1.0
                : 0.7,
            alignment: Alignment.bottomCenter,
            child: Column(
              children: [
                InkWell(
                  onTap: Get.back,
                  borderRadius: Style.bottomSheetRadius,
                  child: SizedBox(
                    height: 35,
                    child: Center(
                      child: Container(
                        width: 32,
                        height: 3,
                        decoration: BoxDecoration(
                          color: colorScheme.outline,
                          borderRadius: const .all(.circular(3)),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Material(
                    type: .transparency,
                    child: child,
                  ),
                ),
                Divider(
                  height: 1,
                  color: colorScheme.outline.withValues(alpha: 0.1),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.viewPaddingOf(context).bottom,
                  ),
                  child: InkWell(
                    onTap: Get.back,
                    child: SizedBox(
                      height: 45,
                      child: Center(
                        child: Text(
                          '关闭',
                          style: TextStyle(color: colorScheme.outline),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ).whenComplete(scrollController.dispose);
    }
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                      children: item.parts.map((e) {
                        final isCurr = e.subId == subId;
                        return ListTile(
                          dense: true,
                          minTileHeight: kTileHeight,
                          contentPadding: const EdgeInsetsDirectional.only(
                            start: 56.0,
                            end: 24.0,
                          ),
                          onTap: () {
                            Get.back();
                            if (!isCurr) {
                              _onlineController.playIndex(
                                index,
                                subId: [e.subId],
                              );
                            }
                          },
                          title: Text.rich(
                            maxLines: 1,
                            overflow: .ellipsis,
                            style: isCurr
                                ? TextStyle(
                                    fontSize: 14,
                                    color: colorScheme.primary,
                                    fontWeight: .bold,
                                  )
                                : TextStyle(
                                    fontSize: 14,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                            TextSpan(
                              children: [
                                if (isCurr) ...[
                                  WidgetSpan(
                                    alignment: .bottom,
                                    child: Image.asset(
                                      Assets.livingStatic,
                                      width: 16,
                                      height: 16,
                                      cacheWidth: 16.cacheSize(context),
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                  const TextSpan(text: '  '),
                                ],
                                TextSpan(text: e.title),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  }
                  return ListTile(
                    dense: true,
                    minTileHeight: kTileHeight,
                    onTap: () {
                      Get.back();
                      if (!isCurr) {
                        _onlineController.playIndex(index);
                      }
                    },
                    title: Text.rich(
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: isCurr
                          ? TextStyle(
                              fontSize: 14,
                              color: colorScheme.primary,
                              fontWeight: .bold,
                            )
                          : const TextStyle(fontSize: 14),
                      TextSpan(
                        children: [
                          if (isCurr) ...[
                            WidgetSpan(
                              alignment: .bottom,
                              child: Image.asset(
                                Assets.livingStatic,
                                width: 16,
                                height: 16,
                                cacheWidth: 16.cacheSize(context),
                                color: colorScheme.primary,
                              ),
                            ),
                            const TextSpan(text: '  '),
                          ],
                          TextSpan(
                            text: item.arc.title,
                          ),
                        ],
                      ),
                    ),
                    trailing: isCurr
                        ? null
                        : iconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              if (index < _onlineController.index!) {
                                _onlineController.index -= 1;
                              }
                              playlist.removeAt(index);
                              context.refresh();
                            },
                            iconColor: colorScheme.outline,
                            size: 28,
                            iconSize: 18,
                          ),
                  );
                },
              ),
            ),
          ],
        );
        if (!_onlineController.reachStart) {
          child = refreshIndicator(
            onRefresh: () => _onlineController.loadPrev(context),
            isClampingScrollPhysics: true,
            child: child,
          );
        }
        return ModalBottomSheetLayout.all(
          child: Column(
            children: [
              InkWell(
                onTap: Get.back,
                borderRadius: Style.bottomSheetRadius,
                child: SizedBox(
                  height: 35,
                  child: Center(
                    child: Container(
                      width: 32,
                      height: 3,
                      decoration: BoxDecoration(
                        color: colorScheme.outline,
                        borderRadius: const .all(.circular(3)),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(child: child),
              Divider(
                height: 1,
                color: colorScheme.outline.withValues(alpha: 0.1),
              ),
              ViewSafeArea.bottom(
                child: InkWell(
                  onTap: Get.back,
                  child: SizedBox(
                    height: 45,
                    child: Center(
                      child: Text(
                        '关闭',
                        style: TextStyle(color: colorScheme.outline),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ).whenComplete(scrollController.dispose);
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  void _showPlaySettings() {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      constraints: BoxConstraints(
        maxWidth: min(640, MediaQuery.shortestSideOf(context)),
      ),
      builder: (context) {
        final colorScheme = ColorScheme.of(context);
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      constraints: const BoxConstraints(),
      builder: (context) {
        final colorScheme = ColorScheme.of(context);
        final child = Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          children: [
            InkWell(
              onTap: Get.back,
              borderRadius: Style.bottomSheetRadius,
              child: SizedBox(
                height: 35,
                child: Center(
                  child: Container(
                    width: 32,
                    height: 3,
                    decoration: BoxDecoration(
                      color: colorScheme.outline,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                      borderRadius: const BorderRadius.all(
                        Radius.circular(3),
                      ),
=======
                      borderRadius: const .all(.circular(3)),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                      borderRadius: const .all(.circular(3)),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                      borderRadius: const .all(.circular(3)),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                    ),
                  ),
                ),
              ),
            ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            Padding(
              padding: EdgeInsets.only(
                top: 12,
                left: 20,
                right: 20,
                bottom: MediaQuery.viewPaddingOf(context).bottom + 20,
              ),
              child: Column(
                spacing: 12,
                crossAxisAlignment: CrossAxisAlignment.start,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            ViewSafeArea.bottom(
              minTop: 12,
              minLeft: 20,
              minRight: 20,
              minBottom: 20,
              child: Column(
                spacing: 12,
                crossAxisAlignment: .start,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                children: [
                  Builder(
                    builder: (context) => Column(
                      spacing: 12,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('播放倍速(${_controller.speed})'),
                        Slider(
                          padding: EdgeInsets.zero,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                      crossAxisAlignment: .start,
                      children: [
                        Text('播放倍速(${_controller.speed})'),
                        Slider(
                          padding: .zero,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                          min: 0.5,
                          max: 2.0,
                          divisions: 15,
                          value: _controller.speed,
                          onChanged: (value) {
                            _controller.speed = value.toPrecision(1);
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                            (context as Element).markNeedsBuild();
=======
                            context.refresh();
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                            context.refresh();
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                            context.refresh();
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                          },
                          onChangeEnd: (_) =>
                              _controller.setSpeed(_controller.speed),
                        ),
                      ],
                    ),
                  ),
                  const Text('播放模式'),
                  Row(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
=======
                    mainAxisAlignment: .spaceAround,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                    mainAxisAlignment: .spaceAround,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                    mainAxisAlignment: .spaceAround,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                    children: PlayRepeat.values
                        .take(4)
                        .map(
                          (e) => _playModeWidget(
                            colorScheme: colorScheme,
                            playMode: e,
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ],
        );
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
        return ModalBottomSheetLayout.width(child: child);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        return ModalBottomSheetLayout.width(child: child);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        return ModalBottomSheetLayout.width(child: child);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      },
    );
  }

  Widget _playModeWidget({
    required ColorScheme colorScheme,
    required PlayRepeat playMode,
  }) {
    final isCurr = playMode == _controller.playMode.value;
    final color = isCurr ? colorScheme.primary : colorScheme.outline;
    return GestureDetector(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      behavior: HitTestBehavior.opaque,
=======
      behavior: .opaque,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      behavior: .opaque,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      behavior: .opaque,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      onTap: () {
        Get.back();
        if (!isCurr) {
          _controller.playMode.value = playMode;
          GStorage.setting.put(SettingBoxKey.audioPlayMode, playMode.index);
        }
      },
      child: Column(
        spacing: 6,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              shape: BoxShape.circle,
=======
              shape: .circle,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
              shape: .circle,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              shape: .circle,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              color: isCurr
                  ? colorScheme.primary.withValues(alpha: 0.15)
                  : colorScheme.onInverseSurface.withValues(alpha: 0.8),
            ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            child: SizedBox(
              width: 40,
              height: 40,
=======
            child: SizedBox.square(
              dimension: 40,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            child: SizedBox.square(
              dimension: 40,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            child: SizedBox.square(
              dimension: 40,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              child: Icon(
                size: 26,
                playMode.icon,
                color: color,
              ),
            ),
          ),
          Text(
            playMode.label,
            style: TextStyle(fontSize: 13, color: color),
          ),
        ],
      ),
    );
  }

  void _showMore() {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      constraints: BoxConstraints(
        maxWidth: min(640, MediaQuery.shortestSideOf(context)),
      ),
      builder: (context) {
        final colorScheme = ColorScheme.of(context);
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewPaddingOf(context).bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      constraints: const BoxConstraints(),
      builder: (context) {
        final colorScheme = ColorScheme.of(context);
        final child = ViewSafeArea.bottom(
          minBottom: 20,
          child: Column(
            mainAxisSize: .min,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            children: [
              InkWell(
                onTap: Get.back,
                borderRadius: Style.bottomSheetRadius,
                child: SizedBox(
                  height: 35,
                  child: Center(
                    child: Container(
                      width: 32,
                      height: 3,
                      decoration: BoxDecoration(
                        color: colorScheme.outline,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                        borderRadius: const BorderRadius.all(
                          Radius.circular(3),
                        ),
=======
                        borderRadius: const .all(.circular(3)),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                        borderRadius: const .all(.circular(3)),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                        borderRadius: const .all(.circular(3)),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                      ),
                    ),
                  ),
                ),
              ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              ListTile(
                dense: true,
                leading: const Icon(Icons.warning_amber_rounded, size: 20),
                title: const Text('举报', style: TextStyle(fontSize: 14)),
                onTap: () {
                  Get.back();
                  PageUtils.reportVideo(_controller.oid.toInt());
                },
              ),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              if (_controller.isUgc)
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.warning_amber_rounded, size: 20),
                  title: const Text('举报', style: TextStyle(fontSize: 14)),
                  onTap: () {
                    Get.back();
                    PageUtils.reportVideo(
                      _isOnline
                          ? _onlineController.oid
                          : _offlineController.audioItem.rawValue!.avid,
                    );
                  },
                ),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              if (_controller.player case final player?) ...[
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.info_outline, size: 20),
                  title: const Text('播放信息', style: TextStyle(fontSize: 14)),
                  onTap: () {
                    Get.back();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                    HeaderControlState.showPlayerInfo(context, player: player);
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                    HeaderControlState.showPlayerInfo(
                      context,
                      player: player,
                    );
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  },
                ),
                if (PlatformUtils.isMobile)
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.volume_up, size: 20),
                    title: Text(
                      '播放器音量: ${player.getProperty('volume').subLength(3)}%',
                      style: const TextStyle(fontSize: 14),
                    ),
                    onTap: () {
                      Get.back();
                      showPlayerVolumeDialog(
                        context,
                        () {},
                        onChanged: player.setVolume,
                      );
                    },
                  ),
              ],
            ],
          ),
        );
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
        return ModalBottomSheetLayout.width(child: child);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        return ModalBottomSheetLayout.width(child: child);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        return ModalBottomSheetLayout.width(child: child);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      },
    );
  }

  Widget _buildActions(DetailItem audioItem) {
    return SizedBox(
      height: 48,
      child: Row(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(
            () => ActionItem(
              animation: _controller.tripleAnimation,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        crossAxisAlignment: .start,
        children: [
          Obx(
            () => ActionItem(
              animation: _onlineController.tripleAnimation,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              icon: const Icon(FontAwesomeIcons.thumbsUp),
              selectIcon: const Icon(
                FontAwesomeIcons.solidThumbsUp,
              ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              selectStatus: _controller.hasLike.value,
              semanticsLabel: '点赞',
              text: NumUtils.numFormat(audioItem.stat.like),
              onStartTriple: _controller.onStartTriple,
              onCancelTriple: _controller.onCancelTriple,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              selectStatus: _onlineController.hasLike.value,
              semanticsLabel: '点赞',
              text: NumUtils.numFormat(audioItem.stat.like),
              onStartTriple: _onlineController.onStartTriple,
              onCancelTriple: _onlineController.onCancelTriple,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            ),
          ),
          Obx(
            () => ActionItem(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              animation: _controller.tripleAnimation,
              icon: const Icon(FontAwesomeIcons.b),
              selectIcon: const Icon(FontAwesomeIcons.b),
              onTap: _controller.actionCoinVideo,
              selectStatus: _controller.hasCoin,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              animation: _onlineController.tripleAnimation,
              icon: const Icon(FontAwesomeIcons.b),
              selectIcon: const Icon(FontAwesomeIcons.b),
              onTap: _onlineController.actionCoinVideo,
              selectStatus: _onlineController.hasCoin,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              semanticsLabel: '投币',
              text: NumUtils.numFormat(
                audioItem.stat.coin,
              ),
            ),
          ),
          Obx(
            () => ActionItem(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              animation: _controller.tripleAnimation,
=======
              animation: _onlineController.tripleAnimation,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
              animation: _onlineController.tripleAnimation,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              animation: _onlineController.tripleAnimation,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              icon: const Icon(FontAwesomeIcons.star),
              selectIcon: const Icon(
                FontAwesomeIcons.solidStar,
              ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              onTap: () => _controller.showFavBottomSheet(context),
              onLongPress: () => _controller.showFavBottomSheet(
                context,
                isLongPress: true,
              ),
              selectStatus: _controller.hasFav.value,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              onTap: () => _onlineController.showFavBottomSheet(context),
              onLongPress: () => _onlineController.showFavBottomSheet(
                context,
                isLongPress: true,
              ),
              selectStatus: _onlineController.hasFav.value,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              semanticsLabel: '收藏',
              text: NumUtils.numFormat(
                audioItem.stat.favourite,
              ),
            ),
          ),
          ActionItem(
            icon: const Icon(FontAwesomeIcons.comment),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            onTap: _controller.showReply,
=======
            onTap: _onlineController.showReply,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            onTap: _onlineController.showReply,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            onTap: _onlineController.showReply,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            semanticsLabel: '评论',
            text: NumUtils.numFormat(
              audioItem.stat.reply,
            ),
          ),
          ActionItem(
            icon: const Icon(
              FontAwesomeIcons.shareFromSquare,
            ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            onTap: () => _controller.actionShareVideo(context),
=======
            onTap: () => _onlineController.actionShareVideo(context),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            onTap: () => _onlineController.actionShareVideo(context),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            onTap: () => _onlineController.actionShareVideo(context),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            selectStatus: false,
            semanticsLabel: '分享',
            text: NumUtils.numFormat(
              audioItem.stat.share,
            ),
          ),
          if (audioItem.associatedItem.hasOid() &&
              audioItem.associatedItem.subId.isNotEmpty)
            ActionItem(
              icon: const Icon(FontAwesomeIcons.circlePlay),
              onTap: () {
                _controller.onPause();
                PageUtils.toVideoPage(
                  cid: audioItem.associatedItem.subId.first.toInt(),
                  aid: audioItem.associatedItem.oid.toInt(),
                );
              },
              selectStatus: false,
              semanticsLabel: '看MV',
              text: '看MV',
            ),
        ],
      ),
    );
  }

  void _onDragStart(ThumbDragDetails details) {
    _controller
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      ..position.value = details.seconds
      ..isDragging = true;
=======
      ..isDragging = true
      ..position.value = details.seconds;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      ..isDragging = true
      ..position.value = details.seconds;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      ..isDragging = true
      ..position.value = details.seconds;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  void _onDragUpdate(ThumbDragDetails details) {
    _controller.position.value = details.seconds;
  }

  void _onSeek(int milliseconds) {
    _controller
      ..isDragging = false
      ..onSeek(Duration(milliseconds: milliseconds));
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildProgressBar(ColorScheme colorScheme) {
    final primary = colorScheme.primary;
    final thumbGlowColor = primary.withAlpha(80);
    final baseBarColor = colorScheme.isDark
        ? const Color(0x33FFFFFF)
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _buildProgressBar() {
    final primary = colorScheme.primary;
    final thumbGlowColor = primary.withAlpha(80);
    final baseBarColor = colorScheme.isDark
        ? Colours.white20
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        : const Color(0x33999999);
    Widget child = Obx(
      () => ProgressBar(
        progress: _controller.position.value,
        total: _controller.duration.value,
        baseBarColor: baseBarColor,
        progressBarColor: primary,
        bufferedBarColor: Colors.transparent,
        thumbColor: primary,
        thumbGlowColor: thumbGlowColor,
        thumbGlowRadius: 0,
        thumbRadius: 6,
        onDragStart: _onDragStart,
        onDragUpdate: _onDragUpdate,
        onSeek: _onSeek,
      ),
    );
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    if (_controller.isUgc && _controller.enableSponsorBlock) {
=======
    if (_controller.isUgc && _controller.enableBlock) {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    if (_controller.isUgc && _controller.enableBlock) {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    if (_controller.isUgc && _controller.enableBlock) {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      child = Stack(
        children: [
          child,
          Positioned(
            left: 0,
            right: 0,
            bottom: 3.5,
            child: Obx(
              () {
                if (_controller.segmentProgressList.isNotEmpty) {
                  return SegmentProgressBar(
                    height: 5,
                    segments: _controller.segmentProgressList,
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      );
    }
    if (kDebugMode || PlatformUtils.isDesktop) {
      child = Row(
        spacing: 10,
        children: [
          Expanded(child: child),
          VolumeButton(controller: _controller),
        ],
      );
    }
    return child;
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildDuration(ColorScheme colorScheme) {
=======
  Widget _buildDuration() {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  Widget _buildDuration() {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  Widget _buildDuration() {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return SizedBox(
      height: 30,
      child: DefaultTextStyle(
        style: TextStyle(fontSize: 13, color: colorScheme.outline),
        child: Row(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
=======
          mainAxisAlignment: .spaceBetween,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
          mainAxisAlignment: .spaceBetween,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          mainAxisAlignment: .spaceBetween,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          children: [
            Obx(() {
              final position = _controller.position.value;
              if (_controller.player != null) {
                return Text(
                  DurationUtils.formatDuration(position),
                );
              }
              return const SizedBox.shrink();
            }),
            Obx(() {
              final duration = _controller.duration.value;
              if (_controller.player != null) {
                return Text(
                  DurationUtils.formatDuration(duration),
                );
              }
              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildControls() {
    return Row(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
=======
      mainAxisAlignment: .spaceEvenly,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      mainAxisAlignment: .spaceEvenly,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      mainAxisAlignment: .spaceEvenly,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      children: [
        Obx(
          () => IconButton(
            onPressed: _showPlaySettings,
            icon: Icon(
              size: 26,
              _controller.playMode.value.icon,
            ),
          ),
        ),
        IconButton(
          onPressed: _controller.playPrev,
          icon: const Icon(
            size: 40,
            Icons.skip_previous_rounded,
          ),
        ),
        IconButton(
          onPressed: _controller.playOrPause,
          icon: AnimatedIcon(
            size: 40,
            icon: AnimatedIcons.play_pause,
            progress: _controller.animController,
          ),
        ),
        IconButton(
          onPressed: _controller.playNext,
          icon: const Icon(
            size: 40,
            Icons.skip_next_rounded,
          ),
        ),
        IconButton(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          onPressed: _showPlaylist,
          icon: const Icon(
            size: 26,
            Icons.menu_rounded,
          ),
=======
          onPressed: _isOnline ? _showOnlinePlaylist : _showOfflinePlaylist,
          icon: const Icon(size: 26, Icons.menu_rounded),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
          onPressed: _isOnline ? _showOnlinePlaylist : _showOfflinePlaylist,
          icon: const Icon(size: 26, Icons.menu_rounded),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          onPressed: _isOnline ? _showOnlinePlaylist : _showOfflinePlaylist,
          icon: const Icon(size: 26, Icons.menu_rounded),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        ),
      ],
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildInfo(ColorScheme colorScheme, bool isPortrait) {
    return Obx(() {
      final audioItem = _controller.audioItem.value;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _buildOfflineInfo() {
    return Obx(() {
      final audioItem = _offlineController.audioItem.value;
      if (audioItem != null) {
        final coverPath = path.join(
          audioItem.entryDirPath,
          PathUtils.coverName,
        );
        return Column(
          children: [
            Expanded(
              child: Center(
                child: ListView(
                  padding: .zero,
                  shrinkWrap: true,
                  physics: platformClampingPhysics,
                  children: [
                    Center(
                      child: GestureDetector(
                        onTap: () => PageUtils.imageView(
                          imgList: [
                            SourceModel(url: coverPath, sourceType: .fileImage),
                          ],
                        ),
                        child: fromHero(
                          tag: coverPath,
                          child: ClipRRect(
                            borderRadius: Style.mdRadius,
                            child: Image.file(
                              File(coverPath),
                              fit: .cover,
                              width: 302,
                              height: 170,
                              cacheHeight: 170.cacheSize(context),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SelectionText(
                      audioItem.title,
                      style: const TextStyle(height: 1.7, fontSize: 16),
                    ),
                    if (audioItem.pageData?.part case final part?)
                      if (part != audioItem.title)
                        Text(
                          part,
                          style: TextStyle(
                            fontSize: 13,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                    if (audioItem.ep?.showTitle case final showTitle?)
                      Text(
                        showTitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    const SizedBox(height: 12),
                    if (audioItem.ownerName != null) ...[
                      GestureDetector(
                        behavior: .opaque,
                        onTap: () {
                          _controller.onPause();
                          Get.toNamed('/member?mid=${audioItem.ownerId}');
                        },
                        child: Text('UP: ${audioItem.ownerName}'),
                      ),
                      const SizedBox(height: 10),
                    ],
                    GestureDetector(
                      onTap: () => Utils.copyText(audioItem.bvid),
                      child: Text(
                        audioItem.bvid,
                        style: TextStyle(color: colorScheme.secondary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }
      return const SizedBox.shrink();
    });
  }

  Widget _buildOnlineInfo() {
    return Obx(() {
      final audioItem = _onlineController.audioItem.value;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      if (audioItem != null) {
        final cover = audioItem.arc.cover.http2https;
        return Column(
          children: [
            Expanded(
              child: Center(
                child: ListView(
                  padding: .zero,
                  shrinkWrap: true,
                  physics: platformClampingPhysics,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  key: const PageStorageKey(_AudioPageState),
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  children: [
                    Center(
                      child: GestureDetector(
                        onTap: () => PageUtils.imageView(
                          imgList: [SourceModel(url: cover)],
                        ),
                        child: fromHero(
                          tag: cover,
                          child: NetworkImgLayer(
                            src: cover,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                            width: 170,
                            height: 170,
                            cacheWidth: false,
=======
                            width: _controller.isUgc ? 302 : 170,
                            height: 170,
                            isCacheWidth: false,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                            width: _controller.isUgc ? 302 : 170,
                            height: 170,
                            isCacheWidth: false,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                            width: _controller.isUgc ? 302 : 170,
                            height: 170,
                            isCacheWidth: false,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SelectionText(
                      audioItem.arc.title,
                      style: const TextStyle(height: 1.7, fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    if (audioItem.owner.hasName()) ...[
                      GestureDetector(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                        behavior: HitTestBehavior.opaque,
=======
                        behavior: .opaque,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                        behavior: .opaque,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                        behavior: .opaque,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                        onTap: () {
                          _controller.onPause();
                          Get.toNamed('/member?mid=${audioItem.owner.mid}');
                        },
                        child: Row(
                          spacing: 6,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                          mainAxisSize: MainAxisSize.min,
=======
                          mainAxisSize: .min,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                          mainAxisSize: .min,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                          mainAxisSize: .min,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                          children: [
                            if (audioItem.owner.hasAvatar())
                              NetworkImgLayer(
                                src: audioItem.owner.avatar,
                                width: 22,
                                height: 22,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                                type: ImageType.avatar,
=======
                                type: .avatar,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                                type: .avatar,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                                type: .avatar,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                              ),
                            Text(
                              audioItem.owner.name,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                    Row(
                      children: [
                        Icon(
                          size: 14,
                          Icons.headphones_outlined,
                          color: colorScheme.outline,
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    ' ${NumUtils.numFormat(audioItem.stat.view)}   '
                                    '${DateFormatUtils.dateFormat(audioItem.arc.publish.toInt(), long: DateFormatUtils.longFormatD)}   ',
                              ),
                              TextSpan(
                                text: audioItem.arc.displayedOid,
                                style: TextStyle(color: colorScheme.secondary),
                                recognizer: NoDeadlineTapGestureRecognizer()
                                  ..onTap = () => Utils.copyText(
                                    audioItem.arc.displayedOid,
                                  ),
                              ),
                            ],
                          ),
                          style: TextStyle(
                            fontSize: 13,
                            color: colorScheme.outline,
                          ),
                        ),
                      ],
                    ),
                    if (audioItem.arc.hasDesc()) ...[
                      const SizedBox(height: 10),
                      SelectionText(audioItem.arc.desc),
                    ],
                  ],
                ),
              ),
            ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            if (isPortrait) ...[
              const SizedBox(height: 10),
              _buildActions(audioItem),
            ],
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          ],
        );
      }
      return const SizedBox.shrink();
    });
  }
}

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
extension _PlayReatExt on PlayRepeat {
  IconData get icon => switch (this) {
    PlayRepeat.pause => Icons.pause_rounded,
    PlayRepeat.listOrder => Icons.keyboard_double_arrow_right_rounded,
    PlayRepeat.singleCycle => Icons.play_circle_outline_rounded,
    PlayRepeat.listCycle => Icons.sync_rounded,
    PlayRepeat.autoPlayRelated => throw UnimplementedError(),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
extension on PlayRepeat {
  IconData get icon => switch (this) {
    .pause => Icons.pause_rounded,
    .listOrder => Icons.keyboard_double_arrow_right_rounded,
    .singleCycle => Icons.play_circle_outline_rounded,
    .listCycle => Icons.sync_rounded,
    .autoPlayRelated => throw UnimplementedError(),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  };
}
