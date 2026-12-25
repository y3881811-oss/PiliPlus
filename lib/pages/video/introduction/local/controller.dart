import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models_new/video/video_detail/episode.dart';
import 'package:PiliPlus/models_new/video/video_detail/stat_detail.dart';
import 'package:PiliPlus/pages/common/common_intro_controller.dart';
import 'package:PiliPlus/pages/download/download/controller.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/plugin/pl_player/models/play_repeat.dart';
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/services/service_locator.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/scroll_offset_helper.dart';
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart'
    show ExtendedNestedScrollController;
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/scheduler.dart' show SchedulerBinding;
import 'package:get/get.dart';

class LocalIntroController extends CommonIntroController {
  @override
  void queryVideoIntro() {}

  @override
  int get copyright => throw UnimplementedError();

  @override
  void actionLikeVideo() {}

  @override
  void actionShareVideo(context) {}

  @override
  void actionTriple() {}

  @override
  Future<void> actionFavVideo({bool isQuick = false}) async {}

  @override
  (Object, int) get getFavRidType => throw UnimplementedError();

  @override
  StatDetail? getStat() => null;

  @override
  bool get isShowOnlineTotal => false;

  @override
  void onChangeEpisode(BaseEpisodeItem episode) => throw UnimplementedError();

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  late final Set<String> aidSet = {};

  @override
  void onClose() {
    aidSet.clear();
    super.onClose();
  }
=======
  @override
  bool get hasEpisodes => list.length > 1;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  @override
  bool get hasEpisodes => list.length > 1;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  @override
  bool get hasEpisodes => list.length > 1;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  void onInit() {
    super.onInit();
    videoDetail.value.title = videoDetailCtr.args['title'];
    final controller = Get.find<DownloadController>();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final list = <BiliDownloadEntryInfo>[];
    for (final seaon in controller.seasons) {
      for (final page in seaon.pages) {
        final items = page.entries..sort(downloadEntrySort);
        final completed = items.where((e) => e.isCompleted);
        list.addAllIf(completed.isNotEmpty, completed);
        if (completed.length == 1) {
          aidSet.add(page.pageId);
        }
      }
    }
    this.list.value = list;
=======
    list = RxList<BiliDownloadEntryInfo>(controller.episodes);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    list = RxList<BiliDownloadEntryInfo>(controller.episodes);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    list = RxList<BiliDownloadEntryInfo>(controller.episodes);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final currCid = videoDetailCtr.cid.value;
    final index = list.indexWhere((e) => e.cid == currCid);
    this.index.value = index;
    if (PlatformUtils.isMobile) {
      onVideoDetailChange(list[index]);
    }
    if (index != 0) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      SchedulerBinding.instance.addPostFrameCallback((_) {
        final (double offset, double remain) = calcFixedItemOffset(
          index: index,
          itemCount: list.length,
          // bottomPadding: ignore view padding
        );
        try {
          final state = videoDetailCtr.scrollKey.currentState;
          if (state != null && state.mounted) {
            final position =
                (state.innerController as ExtendedNestedScrollController)
                    .nestedPositions
                    .first;
            final adjustOffset = adjustScrollOffset(
              offset: offset,
              remain: remain,
              viewportDimension: position.viewportDimension,
            );
            position.localJumpTo(adjustOffset);
          } else if (videoDetailCtr.introScrollCtr?.hasClients ?? false) {
            final position = videoDetailCtr.introScrollCtr!.position;
            final adjustOffset = adjustScrollOffset(
              offset: offset,
              remain: remain,
              viewportDimension: position.viewportDimension,
            );
            position.jumpTo(adjustOffset);
          }
        } catch (_) {
          if (kDebugMode) rethrow;
        }
      });
=======
      SchedulerBinding.instance.addPostFrameCallback(jumpToCurr);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      SchedulerBinding.instance.addPostFrameCallback(jumpToCurr);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      SchedulerBinding.instance.addPostFrameCallback(jumpToCurr);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    }
  }

  final index = (-1).obs;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  final list = RxList<BiliDownloadEntryInfo>();

  @override
  bool nextPlay() {
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late final RxList<BiliDownloadEntryInfo> list;

  @override
  bool nextPlay({bool manual = true}) {
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final next = index.value + 1;
    if (next < list.length) {
      playIndex(next);
      return true;
    } else {
      final playCtr = videoDetailCtr.plPlayerController;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      if (playCtr.playRepeat == PlayRepeat.listCycle) {
=======
      if (playCtr.playRepeat == .listCycle) {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      if (playCtr.playRepeat == .listCycle) {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      if (playCtr.playRepeat == .listCycle) {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        if (list.length == 1) {
          if (playCtr.videoPlayerController case final ctr?) {
            ctr.seek(Duration.zero).whenComplete(ctr.play);
          }
        } else {
          playIndex(0);
        }
        return true;
      }
    }
    return false;
  }

  @override
  bool prevPlay() {
    final prev = index.value - 1;
    if (prev >= 0) {
      playIndex(prev);
      return true;
    }
    return false;
  }

  void playIndex(
    int index, {
    BiliDownloadEntryInfo? entry,
  }) {
    entry ??= list[index];
    videoDetailCtr
      ..onReset()
      ..cover.value = entry.cover
      ..aid = entry.avid
      ..bvid = entry.bvid
      ..cid.value = entry.cid
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      ..args['dirPath'] = entry.entryDirPath
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      ..initFileSource(entry)
      ..initPlayerIfNeeded(false);
    videoDetail
      ..value.title = entry.showTitle
      ..refresh();
    this.index.value = index;
    if (PlatformUtils.isMobile) {
      onVideoDetailChange(entry);
    }
  }

  void onVideoDetailChange(BiliDownloadEntryInfo entry) {
    videoPlayerServiceHandler?.onVideoDetailChange(entry, entry.cid, heroTag);
  }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  void jumpToCurr([_]) {
    final (double offset, double remain) = calcFixedItemOffset(
      index: index.rawValue,
      itemCount: list.length,
    );
    try {
<<<<<<< HEAD
<<<<<<< HEAD
      final state = videoDetailCtr.scrollKey.currentState;
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      final introScrollCtr = videoDetailCtr.introScrollCtr;
      if (introScrollCtr != null && introScrollCtr.hasClients) {
        final position = introScrollCtr.positions.last;
        final adjustOffset = adjustScrollOffset(
          offset: offset,
          remain: remain,
          viewportDimension: position.viewportDimension,
        );
        position.jumpTo(adjustOffset);
<<<<<<< HEAD
<<<<<<< HEAD
      } else if (state != null && state.mounted) {
        final position =
            (state.innerController as ExtendedNestedScrollController)
                .nestedPositions
                .first;
        final adjustOffset = adjustScrollOffset(
          offset: offset,
          remain: remain,
          viewportDimension: position.viewportDimension,
        );
        position.localJumpTo(adjustOffset);
=======
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      } else {
        final state = videoDetailCtr.nestedKey.currentState;
        if (state != null && state.mounted) {
          final position =
              (state.innerController as ExtendedNestedScrollController)
                  .nestedPositions
                  .first;
          final adjustOffset = adjustScrollOffset(
            offset: offset,
            remain: remain,
            viewportDimension: position.viewportDimension,
          );
          position.localJumpTo(adjustOffset);
        }
<<<<<<< HEAD
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      }
    } catch (_) {
      if (kDebugMode) rethrow;
    }
  }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
}
