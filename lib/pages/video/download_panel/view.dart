import 'package:PiliPlus/common/assets.dart';
import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/badge.dart';
import 'package:PiliPlus/common/widgets/button/icon_button.dart';
import 'package:PiliPlus/common/widgets/dialog/dialog.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/stat/stat.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
import 'package:PiliPlus/models/common/badge_type.dart';
import 'package:PiliPlus/models/common/stat_type.dart';
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/models/common/video/base_quality.dart';
import 'package:PiliPlus/models_new/pgc/pgc_info_model/episode.dart' as pgc;
import 'package:PiliPlus/models_new/pgc/pgc_info_model/result.dart';
import 'package:PiliPlus/models_new/video/video_detail/data.dart';
import 'package:PiliPlus/models_new/video/video_detail/episode.dart' as ugc;
import 'package:PiliPlus/models_new/video/video_detail/page.dart';
import 'package:PiliPlus/pages/download/download/view.dart';
import 'package:PiliPlus/pages/video/controller.dart';
import 'package:PiliPlus/pages/video/introduction/ugc/controller.dart';
import 'package:PiliPlus/pages/video/introduction/ugc/widgets/page.dart';
import 'package:PiliPlus/services/download/download_service.dart';
import 'package:PiliPlus/utils/date_utils.dart';
import 'package:PiliPlus/utils/duration_utils.dart';
<<<<<<< HEAD
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:PiliPlus/utils/id_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
<<<<<<< HEAD
=======
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:material_ui/material_ui.dart';
import 'package:super_sliver_list/super_sliver_list.dart';

class DownloadPanel extends StatefulWidget {
  const DownloadPanel({
    super.key,
    required this.index,
    this.pgcItem,
    this.videoDetail,
    required this.episodes,
    required this.scrollController,
    required this.videoDetailController,
    required this.heroTag,
    this.ugcIntroController,
    required this.cidSet,
  });

  final int index;
  final PgcInfoModel? pgcItem;
  final VideoDetailData? videoDetail;
  final List<ugc.BaseEpisodeItem> episodes;
  final ScrollController scrollController;
  final VideoDetailController videoDetailController;
  final String heroTag;
  final UgcIntroController? ugcIntroController;
  final Set<int> cidSet;

  @override
  State<DownloadPanel> createState() => _DownloadPanelState();
}

class _DownloadPanelState extends State<DownloadPanel> {
  final DownloadService _downloadService = Get.find<DownloadService>();
  final ListController _listController = ListController();

  late final cidSet = widget.cidSet;
<<<<<<< HEAD
=======
  bool _audioOnly = false;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  VideoQuality _quality = VideoQuality.fromCode(Pref.defaultVideoQa);
  AudioQuality _audioQuality = AudioQuality.fromCode(Pref.defaultAudioQa);

  late ColorScheme colorScheme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colorScheme = .of(context);
  }

  @override
  void initState() {
    super.initState();
    if (widget.index != -1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _listController.jumpToItem(
          index: widget.index,
          scrollController: widget.scrollController,
          alignment: 0,
        );
      });
    }
  }

  @override
  void dispose() {
    _listController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dividerColor = colorScheme.outline.withValues(alpha: 0.2);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildHeader(),
        _buildBody(),
        Divider(height: 1, color: dividerColor),
        _buildFooter(dividerColor),
      ],
    );
  }

  Widget _buildHeader() {
    final textStyle = TextStyle(color: colorScheme.onSurfaceVariant);
    return Padding(
      padding: const .symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Row(
<<<<<<< HEAD
              spacing: 12,
              children: [
                Text('画质', style: textStyle),
=======
              children: [
                Text('画质 ', style: textStyle),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                Builder(
                  builder: (context) => PopupMenuButton<VideoQuality>(
                    initialValue: _quality,
                    onSelected: (value) {
                      _quality = value;
                      (context as Element).markNeedsBuild();
                    },
                    itemBuilder: (context) => VideoQuality.values
                        .map(
<<<<<<< HEAD
                          (e) => PopupMenuItem(
                            value: e,
                            child: Text(e.desc),
                          ),
                        )
                        .toList(),
                    child: _buildPopupMenuChild(_quality.desc),
                  ),
                ),
                Text('音质', style: textStyle),
=======
                          (e) => PopupMenuItem(value: e, child: Text(e.desc)),
                        )
                        .toList(),
                    child: _buildPopupMenuChild(_quality.shortDesc),
                  ),
                ),
                Text('  音质 ', style: textStyle),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                Builder(
                  builder: (context) => PopupMenuButton<AudioQuality>(
                    initialValue: _audioQuality,
                    onSelected: (value) {
                      _audioQuality = value;
                      (context as Element).markNeedsBuild();
                    },
                    itemBuilder: (context) => AudioQuality.values
                        .map(
<<<<<<< HEAD
                          (e) => PopupMenuItem(
                            value: e,
                            child: Text(e.desc),
                          ),
                        )
                        .toList(),
                    child: _buildPopupMenuChild(_audioQuality.desc),
=======
                          (e) => PopupMenuItem(value: e, child: Text(e.desc)),
                        )
                        .toList(),
                    child: _buildPopupMenuChild(_audioQuality.shortDesc),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  ),
                ),
              ],
            ),
          ),
          Builder(
            builder: (context) => iconButton(
              size: 34,
              iconSize: 20,
<<<<<<< HEAD
=======
              tooltip: '只缓存音频',
              onPressed: () {
                _audioOnly = !_audioOnly;
                (context as Element).markNeedsBuild();
              },
              icon: Icon(
                _audioOnly ? MdiIcons.musicCircle : MdiIcons.musicCircleOutline,
                color: _audioOnly
                    ? colorScheme.onSurfaceVariant
                    : colorScheme.outline,
              ),
            ),
          ),
          Builder(
            builder: (context) => iconButton(
              size: 34,
              iconSize: 20,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              tooltip: '缓存字幕/分段',
              onPressed: () {
                _downloadService.toggleCachePlayInfo();
                (context as Element).markNeedsBuild();
              },
              icon: Icon(
                _downloadService.cachePlayInfo
                    ? Icons.subtitles_outlined
                    : Icons.subtitles_off_outlined,
                color: _downloadService.cachePlayInfo
                    ? colorScheme.onSurfaceVariant
                    : colorScheme.outline,
              ),
            ),
          ),
          if (PlatformUtils.isMobile)
            StreamBuilder(
              stream: Connectivity().onConnectivityChanged,
              builder: (context, snapshot) {
                if (snapshot.data case final data?) {
                  return Padding(
                    padding: const .only(left: 6),
                    child: Icon(
                      data.contains(ConnectivityResult.wifi)
                          ? Icons.wifi
                          : Icons.signal_cellular_alt,
                      size: 20,
                      color: colorScheme.primary,
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            )
          else if (kDebugMode)
            Padding(
              padding: const .only(left: 6),
              child: Icon(
                Icons.wifi,
                size: 20,
                color: colorScheme.primary,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPopupMenuChild(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(height: 1),
            strutStyle: const StrutStyle(height: 1, leading: 0),
          ),
          Icon(
            size: 18,
            Icons.keyboard_arrow_down,
            color: colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    final episodes = widget.episodes;
    return Expanded(
      child: Material(
        type: MaterialType.transparency,
        child: CustomScrollView(
          controller: widget.scrollController,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(bottom: 100),
              sliver: SuperSliverList.builder(
                itemCount: episodes.length,
                listController: _listController,
                itemBuilder: (context, index) {
                  final episode = episodes[index];
<<<<<<< HEAD
                  final hasParts =
                      episode is ugc.EpisodeItem && episode.pages!.length > 1;
                  Widget child = _buildItem(
                    index: index,
                    hasParts: hasParts,
                    episode: episode,
                    isCurrentIndex: index == widget.index,
                  );
                  if (hasParts) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        child,
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          child: PagePanel(
                            parts: episode.pages,
                            cover: episode.arc?.pic,
                            ugcIntroController: widget.ugcIntroController!,
                            bvid: episode.bvid ?? IdUtils.av2bv(episode.aid!),
                            cidSet: cidSet,
                            onDownload: (part) => _onDownload(
                              indexInSeason: index,
                              episode: part,
                              parent: episode,
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  return child;
=======
                  final isCurr = index == widget.index;
                  final hasParts =
                      episode is ugc.EpisodeItem && episode.pages!.length > 1;
                  return Builder(
                    builder: (context) {
                      Widget child = _buildItem(
                        context,
                        index: index,
                        hasParts: hasParts,
                        episode: episode,
                        isCurrentIndex: isCurr,
                      );
                      if (hasParts) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            child,
                            Padding(
                              padding: const .symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              child: PagePanel(
                                isCurr: isCurr,
                                parts: episode.pages,
                                cover: episode.arc?.pic,
                                ugcIntroController: widget.ugcIntroController!,
                                bvid:
                                    episode.bvid ?? IdUtils.av2bv(episode.aid!),
                                cidSet: cidSet,
                                onDownload: (part) => _onDownload(
                                  indexInSeason: index,
                                  episode: part,
                                  parent: episode,
                                ),
                              ),
                            ),
                          ],
                        );
                      }
                      return child;
                    },
                  );
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @pragma('vm:notify-debugger-on-exception')
  bool _onDownload({
    required int indexInSeason,
    required ugc.BaseEpisodeItem episode,
<<<<<<< HEAD
    bool isFromList = false,
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    bool isDownloadAll = false,
    ugc.EpisodeItem? parent,
  }) {
    final cid = episode.cid;
    // on download
    if (cid == null) {
      SmartDialog.showToast('null cid');
      return false;
    }

    if (cidSet.contains(cid)) {
      if (kDebugMode) {
        SmartDialog.showToast('downloaded');
      }
      return false;
    }

    if (episode is ugc.EpisodeItem) {
      final pages = episode.pages!;
      if (pages.length > 1) {
<<<<<<< HEAD
        if (isFromList && kDebugMode) {
          SmartDialog.showToast('hasParts');
        }
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        if (isDownloadAll) {
          for (int i = 0; i < pages.length; i++) {
            _onDownload(
              indexInSeason: indexInSeason,
              episode: pages[i],
              parent: episode,
            );
          }
          return true;
        }
        return false;
      }
    }

    try {
      switch (episode) {
        case Part part:
          _downloadService.downloadVideo(
            page: part,
            videoDetail: parent == null ? widget.videoDetail : null,
            videoArc: parent,
            videoQuality: _quality,
            audioQuality: _audioQuality,
            seasonInfo: widget.videoDetail?.seasonInfo(indexInSeason),
<<<<<<< HEAD
=======
            audioOnly: _audioOnly,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          );
          break;
        case ugc.EpisodeItem episode:
          _downloadService.downloadVideo(
            page: episode.pages!.first,
            videoDetail: null,
            videoArc: episode,
            videoQuality: _quality,
            audioQuality: _audioQuality,
            seasonInfo: widget.videoDetail?.seasonInfo(indexInSeason),
<<<<<<< HEAD
=======
            audioOnly: _audioOnly,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          );
          break;
        case pgc.EpisodeItem episode:
          _downloadService.downloadBangumi(
            index: indexInSeason,
            pgcItem: widget.pgcItem!,
            episode: episode,
            quality: _quality,
            audioQuality: _audioQuality,
<<<<<<< HEAD
=======
            audioOnly: _audioOnly,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          );
          break;
      }
      cidSet.add(cid);
      return true;
    } catch (e, s) {
      Utils.reportError(e, s);
      SmartDialog.showToast(e.toString());
    }
    return false;
  }

<<<<<<< HEAD
  Widget _buildItem({
=======
  Widget _buildItem(
    BuildContext parentContext, {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required int index,
    required bool hasParts,
    required bool isCurrentIndex,
    required ugc.BaseEpisodeItem episode,
  }) {
    late String title;
    num? duration;
    int? pubdate;
    int? view;
    int? danmaku;
    bool? isCharging;
    int? cid;

    String? cover;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    bool? cacheWidth;
=======
    bool? isCacheWidth;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    bool? isCacheWidth;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    bool? isCacheWidth;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

    switch (episode) {
      case Part part:
        cid = part.cid;
        cover = part.firstFrame ?? widget.videoDetail?.pic;
        title = part.part ?? widget.videoDetail!.title!;
        duration = part.duration;
        pubdate = part.ctime;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        cacheWidth = part.dimension?.cacheWidth;
=======
        isCacheWidth = part.dimension?.isCacheWidth;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        isCacheWidth = part.dimension?.isCacheWidth;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        isCacheWidth = part.dimension?.isCacheWidth;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        break;
      case ugc.EpisodeItem item:
        cid = item.cid;
        title = item.title!;
        if (item.arc case final arc?) {
          cover = arc.pic;
          duration = arc.duration;
          pubdate = arc.pubdate;
          if (arc.stat case final stat?) {
            view = stat.view;
            danmaku = stat.danmaku;
          }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          cacheWidth = arc.dimension?.cacheWidth;
=======
          isCacheWidth = arc.dimension?.isCacheWidth;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
          isCacheWidth = arc.dimension?.isCacheWidth;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          isCacheWidth = arc.dimension?.isCacheWidth;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        }
        if (item.attribute == 8) {
          isCharging = true;
        }
        break;
      case pgc.EpisodeItem item:
        cid = item.cid;
        title = item.showTitle ?? item.title!;
        cover = item.cover;
        if (item.from == 'pugv') {
          duration = item.duration;
          view = item.play;
        } else {
          duration = item.duration == null ? null : item.duration! ~/ 1000;
        }
        pubdate = item.pubTime;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        cacheWidth = item.dimension?.cacheWidth;
=======
        isCacheWidth = item.dimension?.isCacheWidth;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        isCacheWidth = item.dimension?.isCacheWidth;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        isCacheWidth = item.dimension?.isCacheWidth;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        break;
    }
    late final primary = colorScheme.primary;

    return Padding(
<<<<<<< HEAD
      padding: const EdgeInsets.only(bottom: 2),
      child: SizedBox(
        height: 110,
        child: Builder(
          builder: (context) {
            return Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () {
                  if (_onDownload(
                    indexInSeason: index,
                    episode: episode,
                    isFromList: true,
                  )) {
                    (context as Element).markNeedsBuild();
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Style.safeSpace,
                    vertical: 5,
                  ),
                  child: Row(
                    spacing: 10,
                    children: [
                      if (cover?.isNotEmpty == true)
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            NetworkImgLayer(
                              src: cover,
                              width: 160,
                              height: 100,
<<<<<<< HEAD
<<<<<<< HEAD
                              cacheWidth: cacheWidth,
=======
                              isCacheWidth: isCacheWidth ?? true,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                              isCacheWidth: isCacheWidth ?? true,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
                            ),
                            if (duration != null && duration > 0)
                              PBadge(
                                text: DurationUtils.formatDuration(duration),
                                right: 6.0,
                                bottom: 6.0,
                                type: PBadgeType.gray,
                              ),
                            if (isCharging == true)
                              const PBadge(
                                text: '充电专属',
                                top: 6,
                                right: 6,
                                type: PBadgeType.error,
                              )
                            else if (episode.badge != null)
                              PBadge(
                                text: episode.badge,
                                top: 6,
                                right: 6,
                                type: episode.badgeType,
                              ),
                          ],
                        )
                      else if (isCurrentIndex)
                        Image.asset(
                          Assets.livingStatic,
                          color: primary,
                          height: 12,
                          cacheHeight: 12.cacheSize(context),
                          semanticLabel: '正在播放：',
                        ),
                      Expanded(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    title,
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      height: 1.42,
                                      letterSpacing: 0.3,
                                      fontWeight: isCurrentIndex
                                          ? FontWeight.bold
                                          : null,
                                      color: isCurrentIndex ? primary : null,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (pubdate != null)
                                  Text(
                                    DateFormatUtils.format(pubdate),
                                    maxLines: 1,
                                    style: TextStyle(
                                      fontSize: 12,
                                      height: 1,
                                      color: colorScheme.outline,
                                      overflow: TextOverflow.clip,
                                    ),
                                  ),
                                const SizedBox(height: 2),
                                Row(
                                  spacing: 8,
                                  children: [
                                    if (view != null)
                                      StatWidget(
                                        value: view,
                                        type: StatType.play,
                                      ),
                                    if (danmaku != null)
                                      StatWidget(
                                        value: danmaku,
                                        type: StatType.danmaku,
                                      ),
                                  ],
                                ),
                              ],
                            ),
                            if (!hasParts && cidSet.contains(cid))
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Icon(
                                  size: 13,
                                  color: colorScheme.secondary.withValues(
                                    alpha: 0.8,
                                  ),
                                  FontAwesomeIcons.circleDown,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
=======
      padding: const .only(bottom: 2),
      child: SizedBox(
        height: 110,
        child: Material(
          type: .transparency,
          child: InkWell(
            onTap: () async {
              bool isDownloadAll = false;
              if (episode is ugc.EpisodeItem) {
                if (episode.pages!.length > 1) {
                  isDownloadAll = await showConfirmDialog(
                    context: parentContext,
                    title: const Text('确定缓存全部分 P？'),
                  );
                }
              }
              if (!parentContext.mounted) return;
              if (_onDownload(
                indexInSeason: index,
                episode: episode,
                isDownloadAll: isDownloadAll,
              )) {
                parentContext.refresh();
              }
            },
            child: Padding(
              padding: const .symmetric(
                horizontal: Style.safeSpace,
                vertical: 5,
              ),
              child: Row(
                spacing: 10,
                children: [
                  if (cover?.isNotEmpty == true)
                    Stack(
                      clipBehavior: .none,
                      children: [
                        NetworkImgLayer(
                          src: cover,
                          width: 160,
                          height: 100,
                          isCacheWidth: isCacheWidth ?? true,
                        ),
                        if (duration != null && duration > 0)
                          PBadge(
                            text: DurationUtils.formatDuration(duration),
                            right: 6.0,
                            bottom: 6.0,
                            type: .gray,
                          ),
                        if (isCharging == true)
                          const PBadge(
                            text: '充电专属',
                            top: 6,
                            right: 6,
                            type: .error,
                          )
                        else if (episode.badge != null)
                          PBadge(
                            text: episode.badge,
                            top: 6,
                            right: 6,
                            type: episode.badgeType,
                          ),
                      ],
                    )
                  else if (isCurrentIndex)
                    Image.asset(
                      Assets.livingStatic,
                      color: primary,
                      height: 12,
                      cacheHeight: 12.cacheSize(context),
                      semanticLabel: '正在播放：',
                    ),
                  Expanded(
                    child: Stack(
                      clipBehavior: .none,
                      children: [
                        Column(
                          mainAxisSize: .min,
                          crossAxisAlignment: .start,
                          children: [
                            Expanded(
                              child: Text(
                                title,
                                textAlign: .start,
                                style: TextStyle(
                                  height: 1.42,
                                  letterSpacing: 0.3,
                                  fontWeight: isCurrentIndex ? .bold : null,
                                  color: isCurrentIndex ? primary : null,
                                ),
                                maxLines: 2,
                                overflow: .ellipsis,
                              ),
                            ),
                            if (pubdate != null)
                              Text(
                                DateFormatUtils.format(pubdate),
                                maxLines: 1,
                                style: TextStyle(
                                  fontSize: 12,
                                  height: 1,
                                  color: colorScheme.outline,
                                  overflow: .clip,
                                ),
                              ),
                            const SizedBox(height: 2),
                            Row(
                              spacing: 8,
                              children: [
                                if (view != null)
                                  StatWidget(
                                    value: view,
                                    type: .play,
                                  ),
                                if (danmaku != null)
                                  StatWidget(
                                    value: danmaku,
                                    type: .danmaku,
                                  ),
                              ],
                            ),
                          ],
                        ),
                        if (!hasParts && cidSet.contains(cid))
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Icon(
                              size: 13,
                              color: colorScheme.secondary.withValues(
                                alpha: 0.8,
                              ),
                              FontAwesomeIcons.circleDown,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        ),
      ),
    );
  }

  Widget _buildFooter(Color dividerColor) {
    return Ink(
      color: colorScheme.surfaceContainer,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Row(
        children: [
          _buildBottomBtn(
            text: '缓存全部',
            onTap: () {
              showConfirmDialog(
                context: context,
                title: const Text('确定缓存全部？'),
                onConfirm: () {
                  for (int i = 0; i < widget.episodes.length; i++) {
                    _onDownload(
                      indexInSeason: i,
                      episode: widget.episodes[i],
                      isDownloadAll: true,
                    );
                  }
                  if (mounted) setState(() {});
                },
              );
            },
          ),
          SizedBox(
            height: 20,
            child: VerticalDivider(
              width: 1,
              color: dividerColor,
            ),
          ),
          _buildBottomBtn(
            text: '查看缓存',
            onTap: () => Navigator.of(context).push(
              GetPageRoute(page: () => const DownloadPage()),
            ),
          ),
        ],
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      child: ViewSafeArea.bottom(
        child: Row(
          children: [
            _buildBottomBtn(
              text: '缓存全部',
              onTap: () {
                showConfirmDialog(
                  context: context,
                  title: const Text('确定缓存全部？'),
                  onConfirm: () {
                    for (int i = 0; i < widget.episodes.length; i++) {
                      _onDownload(
                        indexInSeason: i,
                        episode: widget.episodes[i],
                        isDownloadAll: true,
                      );
                    }
                    if (mounted) setState(() {});
                  },
                );
              },
            ),
            SizedBox(
              height: 20,
              child: VerticalDivider(
                width: 1,
                color: dividerColor,
              ),
            ),
            _buildBottomBtn(
              text: '查看缓存',
              onTap: () => Navigator.of(context).push(
                GetPageRoute(page: () => const DownloadPage()),
              ),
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
      ),
    );
  }

  Widget _buildBottomBtn({
    required String text,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 40,
          width: double.infinity,
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
