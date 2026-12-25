import 'dart:async';

import 'package:PiliPlus/common/widgets/appbar/appbar.dart';
import 'package:PiliPlus/common/widgets/flutter/pop_scope.dart';
import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/models_new/download/bili_download_entry_info.dart';
import 'package:PiliPlus/models_new/download/download_info.dart';
import 'package:PiliPlus/pages/common/multi_select/base.dart';
import 'package:PiliPlus/pages/download/detail/widgets/item.dart';
import 'package:PiliPlus/pages/download/download/controller.dart';
import 'package:PiliPlus/pages/download/download/widgets/page.dart';
import 'package:PiliPlus/pages/download/download/widgets/season.dart';
import 'package:PiliPlus/pages/download/download_action_mixin.dart';
import 'package:PiliPlus/pages/download/search/view.dart';
import 'package:PiliPlus/services/download/download_service.dart';
import 'package:PiliPlus/utils/extension/iterable_ext.dart';
import 'package:PiliPlus/utils/grid.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:collection/collection.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart'
    hide SliverGridDelegateWithMaxCrossAxisExtent;

class DownloadPage extends StatefulWidget {
  const DownloadPage({super.key});

  @override
  State<DownloadPage> createState() => _DownloadPageState();
}

class _DownloadPageState extends State<DownloadPage>
    with GridMixin, BaseDownloadActionMixin<DownloadPage, DownloadSeasonInfo> {
  final _progress = ChangeNotifier();
  final _controller = Get.put(DownloadController());

  @override
  final downloadService = Get.find<DownloadService>();

  @override
  BaseMultiSelectMixin<DownloadSeasonInfo> get multiSelectCtr => _controller;

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Future<bool> onUpdate(
    Future<bool> Function(BiliDownloadEntryInfo e) toElement,
  ) async {
    if (checkUpdateCount(_controller.checkedCount)) return false;

    bool dismiss = false;
    SmartDialog.showLoading(
      onDismiss: () {
        dismiss = true;
        _controller.handleSelect();
      },
    );

    bool isSuccess = true;
    for (final chunk in _controller.allChecked.mapChunked(
      kUpdateConcurrency,
      (season) async {
        bool isSuccess = true;
        for (final chunk in season.pages.mapChunked(
          kUpdateConcurrency,
          (page) async {
            bool isSuccess = true;
            for (final chunk in page.entries.mapChunked(
              kUpdateConcurrency,
              toElement,
            )) {
              final res = await Future.wait(chunk);
              if (res.any((e) => !e)) isSuccess = false;
              if (dismiss) break;
            }
            return isSuccess;
          },
        )) {
          final res = await Future.wait(chunk);
          if (res.any((e) => !e)) isSuccess = false;
          if (dismiss) break;
        }
        return isSuccess;
      },
    )) {
      final res = await Future.wait(chunk);
      if (res.any((e) => !e)) isSuccess = false;
      if (dismiss) break;
    }

    toastUpdateResult(dismiss, isSuccess);

    return isSuccess;
  }

  Future<void> _updateSeasonDm(DownloadSeasonInfo seasonInfo) => _updateSeason(
    seasonInfo,
    (e) => downloadService.downloadDanmaku(entry: e, isUpdate: true),
  );

  Future<void> _updateSeasonSeg(DownloadSeasonInfo seasonInfo) =>
      _updateSeason(seasonInfo, downloadService.updateSegments);

  Future<void> _updateSeasonVolume(DownloadSeasonInfo seasonInfo) =>
      _updateSeason(seasonInfo, downloadService.updateVolume);

  Future<void> _updateSeasonPlayInfo(DownloadSeasonInfo seasonInfo) =>
      _updateSeason(seasonInfo, downloadService.updatePlayInfo);

  Future<void> _updateSeasonSeasonInfo(DownloadSeasonInfo seasonInfo) =>
      _updateSeason(
        seasonInfo,
        downloadService.updateSeasonInfo,
      ).then(downloadService.refreshIfUpdated);

  Future<bool> _updateSeason(
    DownloadSeasonInfo seasonInfo,
    Future<bool> Function(BiliDownloadEntryInfo e) toElement,
  ) async {
    if (checkUpdateCount(
      seasonInfo.pages.fold(0, (a, b) => a + b.entries.length),
    )) {
      return false;
    }

    bool dismiss = false;
    SmartDialog.showLoading(onDismiss: () => dismiss = true);

    bool isSuccess = true;

    for (final chunk in seasonInfo.pages.mapChunked(
      kUpdateConcurrency,
      (page) async {
        bool isSuccess = true;
        for (final chunk in page.entries.mapChunked(
          kUpdateConcurrency,
          toElement,
        )) {
          final res = await Future.wait(chunk);
          if (res.any((e) => !e)) isSuccess = false;
          if (dismiss) break;
        }
        return isSuccess;
      },
    )) {
      final res = await Future.wait(chunk);
      if (res.any((e) => !e)) isSuccess = false;
      if (dismiss) break;
    }

    toastUpdateResult(dismiss, isSuccess);

    return isSuccess;
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final padding = MediaQuery.viewPaddingOf(context);
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return Obx(() {
      final enableMultiSelect = _controller.enableMultiSelect.value;
      return popScope(
        canPop: !enableMultiSelect,
        onPopInvokedWithResult: (didPop, result) {
          if (enableMultiSelect) {
            _controller.handleSelect();
          }
        },
        child: SimpleScaffold(
          appBar: MultiSelectAppBarWidget(
            ctr: _controller,
            actions: [updateBtn()],
            child: AppBar(
              title: const Text('离线缓存'),
              actions: [
                IconButton(
                  tooltip: '搜索',
                  onPressed: () async {
                    await downloadService.waitForInitialization;
                    if (!mounted) return;
                    Get.to(DownloadSearchPage(progress: _progress));
                  },
                  icon: const Icon(Icons.search),
                ),
                IconButton(
                  tooltip: '多选',
                  onPressed: () {
                    if (enableMultiSelect) {
                      _controller.handleSelect();
                    } else {
                      _controller.enableMultiSelect.value = true;
                    }
                  },
                  icon: const Icon(Icons.edit_note),
                ),
                const SizedBox(width: 6),
              ],
            ),
          ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          body: Padding(
            padding: EdgeInsets.only(left: padding.left, right: padding.right),
=======
          body: ViewSafeArea.horizontal(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
          body: ViewSafeArea.horizontal(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          body: ViewSafeArea.horizontal(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            child: CustomScrollView(
              slivers: [
                Obx(() {
                  final entry =
                      downloadService.waitDownloadQueue.firstWhereOrNull(
                        (e) => e.cid == downloadService.curCid,
                      ) ??
                      downloadService.waitDownloadQueue.firstOrNull;
                  if (entry != null) {
                    return SliverMainAxisGroup(
                      slivers: [
                        SliverPadding(
                          padding: const EdgeInsets.only(left: 12, bottom: 7),
                          sliver: SliverToBoxAdapter(
                            child: Text(
                              '正在缓存 (${downloadService.waitDownloadQueue.length})',
                            ),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: SizedBox(
                            height: 110,
                            child: DetailItem(
                              entry: entry,
                              progress: _progress,
                              downloadService: downloadService,
                              showTitle: true,
                              isCurr: true,
                              controller: _controller,
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  return const SliverToBoxAdapter();
                }),
                Obx(() {
                  if (_controller.seasons.isNotEmpty) {
                    return SliverMainAxisGroup(
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.only(
                            left: 12,
                            bottom: 7,
                            top: downloadService.waitDownloadQueue.isEmpty
                                ? 0
                                : 7,
                          ),
                          sliver: const SliverToBoxAdapter(
                            child: Text('已缓存视频'),
                          ),
                        ),
                        SliverGrid.builder(
                          gridDelegate: gridDelegate,
                          itemBuilder: (context, index) {
                            final season = _controller.seasons[index];
                            final seasonInfo = season.seasonInfo;
                            final pages = season.pages;

                            if (seasonInfo != null && pages.length > 1) {
                              return SeasonInfoItem(
                                controller: _controller,
                                downloadService: downloadService,
                                seasonInfo: seasonInfo,
                                season: season,
                                enableMultiSelect: enableMultiSelect,
                                progress: _progress,
                                updateSeasonDm: _updateSeasonDm,
                                updateSeasonSeg: _updateSeasonSeg,
                                updateSeasonVolume: _updateSeasonVolume,
                                updateSeasonPlayInfo: _updateSeasonPlayInfo,
                                updateSeasonSeasonInfo: _updateSeasonSeasonInfo,
                              );
                            }

                            final page = pages.first;
                            if (pages.length == 1 && page.entries.length == 1) {
                              final entry = page.entries.first;
                              return DetailItem(
                                entry: entry,
                                progress: _progress,
                                downloadService: downloadService,
                                showTitle: true,
                                onDelete: () {
                                  downloadService.deleteDownload(
                                    entry: entry,
                                    removeList: true,
                                  );
                                  GStorage.watchProgress.delete(
                                    entry.cid.toString(),
                                  );
                                },
                                checked: season.checked,
                                onSelect: (_) => _controller.onSelect(season),
                                controller: _controller,
                              );
                            }

                            return PageInfoItem(
                              controller: _controller,
                              downloadService: downloadService,
                              seasonInfo: season,
                              pageInfo: page,
                              enableMultiSelect: enableMultiSelect,
                              progress: _progress,
                              updatePageDm: updatePageDm,
                              updatePageSeg: updatePageSeg,
                              updatePageVolume: updatePageVolume,
                              updatePagePlayInfo: updatePagePlayInfo,
                              updatePageSeasonInfo: updatePageSeasonInfo,
                            );
                          },
                          itemCount: _controller.seasons.length,
                        ),
                      ],
                    );
                  }
                  if (downloadService.waitDownloadQueue.isNotEmpty) {
                    return const SliverToBoxAdapter();
                  }
                  return const HttpError();
                }),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                SliverToBoxAdapter(
                  child: SizedBox(height: padding.bottom + 100),
                ),
=======
                const ViewSliverSafeArea.bottom(),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                const ViewSliverSafeArea.bottom(),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                const ViewSliverSafeArea.bottom(),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              ],
            ),
          ),
        ),
      );
    });
  }
}
