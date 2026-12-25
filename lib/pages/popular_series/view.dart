import 'dart:math';

import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
import 'package:PiliPlus/common/widgets/scroll_physics.dart'
    show ReloadScrollPhysics;
import 'package:PiliPlus/common/widgets/sliver/sliver_floating_header.dart';
import 'package:PiliPlus/common/widgets/video_card/video_card_h.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/common/video/source_type.dart';
import 'package:PiliPlus/models/model_hot_video_item.dart';
import 'package:PiliPlus/models_new/popular/popular_series_one/config.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/pages/popular_series/controller.dart';
import 'package:PiliPlus/utils/grid.dart';
import 'package:PiliPlus/utils/page_utils.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/pages/common/play_all_btn_mixin.dart';
import 'package:PiliPlus/pages/popular_series/controller.dart';
import 'package:PiliPlus/utils/device_utils.dart';
import 'package:PiliPlus/utils/grid.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/scroll_offset_helper.dart'
    show calcItemCenteredOffset;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class PopularSeriesPage extends StatefulWidget {
  const PopularSeriesPage({super.key});

  @override
  State<PopularSeriesPage> createState() => _PopularSeriesPageState();
}

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
class _PopularSeriesPageState extends State<PopularSeriesPage> with GridMixin {
  final _controller = Get.put(PopularSeriesController());

=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
class _PopularSeriesPageState extends State<PopularSeriesPage>
    with GridMixin, PlayAllBtnMixin {
  final _controller = Get.put(PopularSeriesController());

  late ColorScheme colorScheme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colorScheme = ColorScheme.of(context);
  }

<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  @override
  Widget build(BuildContext context) {
    return SimpleScaffold(
      appBar: AppBar(
        title: Obx(() {
          final config = _controller.config.value;
          if (config != null) {
            return Text(config.name!);
          }
          return const Text('每周必看');
        }),
      ),
      body: refreshIndicator(
        onRefresh: _controller.onRefresh,
        child: CustomScrollView(
          physics: ReloadScrollPhysics(controller: _controller),
          slivers: [
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            ViewSliverSafeArea(
=======
            ViewSliverSafeArea.all(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            ViewSliverSafeArea.all(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            ViewSliverSafeArea.all(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              sliver: Obx(() => _buildBody(_controller.loadingState.value)),
            ),
          ],
        ),
      ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      fab: ViewSafeArea.fab(
        minRight: kFloatingActionButtonMargin,
        minBottom: kFloatingActionButtonMargin,
        child: Obx(() {
          if (_controller.loadingState.value case Success(:final response)) {
            return playAllBtn(() => toVideoPage(response!.first));
          }
          return const SizedBox.shrink();
        }),
      ),
    );
  }

  void toVideoPage(
    HotVideoItemModel item, {
    int index = 0,
    bool isPlayAll = true,
  }) {
    final config = _controller.config.value;
    PageUtils.toVideoPage(
      bvid: item.bvid,
      cid: item.cid!,
      dimension: item.dimension,
      title: item.title,
      cover: item.cover,
      extraArguments: isPlayAll
          ? {
              'sourceType': SourceType.playlist,
              'favTitle': '每周必看 ${config?.label ?? ''}',
              'mediaId': config?.mediaId,
              'desc': true,
              'oid': item.aid,
              'isContinuePlaying': index != 0,
            }
          : null,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );
  }

  Widget _buildBody(LoadingState<List<HotVideoItemModel>?> value) {
    switch (value) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      case Loading():
=======
      case Loading _:
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      case Loading _:
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      case Loading _:
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        return gridSkeleton;
      case Success<List<HotVideoItemModel>?>(:final response):
        Widget sliver;
        if (response != null && response.isNotEmpty) {
          sliver = SliverGrid.builder(
            gridDelegate: gridDelegate,
            itemCount: response.length,
            itemBuilder: (context, index) {
              final item = response[index];
              return VideoCardH(
                videoItem: item,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                onTap: () {
                  final config = _controller.config.value;
                  PageUtils.toVideoPage(
                    bvid: item.bvid,
                    cid: item.cid!,
                    dimension: item.dimension,
                    extraArguments: {
                      'sourceType': SourceType.playlist,
                      'favTitle': '每周必看 ${config?.label ?? ''}',
                      'mediaId': config?.mediaId,
                      'desc': true,
                      'oid': item.aid,
                      'isContinuePlaying': index != 0,
                    },
                  );
                },
=======
                onTap: () =>
                    toVideoPage(item, index: index, isPlayAll: isPlayAll.value),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                onTap: () =>
                    toVideoPage(item, index: index, isPlayAll: isPlayAll.value),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                onTap: () =>
                    toVideoPage(item, index: index, isPlayAll: isPlayAll.value),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              );
            },
          );
        } else {
          sliver = HttpError(onReload: _controller.onReload);
        }
        if (_controller.config.value case final config?) {
          sliver = SliverMainAxisGroup(
            slivers: [
              _buildSeriesList(config),
              sliver,
            ],
          );
        }
        return sliver;
      case Error(:final errMsg):
        return HttpError(
          errMsg: errMsg,
          onReload: _controller.onReload,
        );
    }
  }

  Widget _buildSeriesList(PopularSeriesConfig config) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final colorScheme = ColorScheme.of(context);
    Widget child = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        final number = _controller.number;
        final seriesList = _controller.seriesList!;
        final size = MediaQuery.sizeOf(context);
        final padding = MediaQuery.viewPaddingOf(context);
        final width = min(
          min(
            size.width - padding.horizontal - 80,
            size.height - padding.vertical - 48,
          ),
          525.0,
        );
        final currIndex = seriesList.indexWhere((e) => e.number == number);
        final controller = ScrollController(
          initialScrollOffset: max(0, currIndex * 44 + 34 - width / 2),
        );
        showDialog(
          context: context,
          builder: (context) => Dialog(
            clipBehavior: Clip.hardEdge,
            child: SizedBox(
              width: width,
              height: width,
              child: ListView.builder(
                controller: controller,
                padding: const EdgeInsets.symmetric(vertical: 12),
                itemCount: seriesList.length,
                itemExtent: 44,
                itemBuilder: (context, index) {
                  final item = seriesList[index];
                  final isCurr = index == currIndex;
                  return ListTile(
                    dense: true,
                    minTileHeight: 44,
                    enabled: !isCurr,
                    onTap: () {
                      Get.back();
                      if (!isCurr) {
                        _controller
                          ..number = item.number!
                          ..onReload();
                      }
                    },
                    title: Text(
                      item.name!,
                      style: const TextStyle(fontSize: 14),
                    ),
                    trailing: isCurr ? const Icon(Icons.check, size: 20) : null,
                    contentPadding: const EdgeInsetsGeometry.symmetric(
                      horizontal: 16,
                    ),
                  );
                },
              ),
            ),
          ),
        ).whenComplete(controller.dispose);
      },
=======
    Widget child = GestureDetector(
      behavior: .opaque,
      onTap: _showSeriesList,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    Widget child = GestureDetector(
      behavior: .opaque,
      onTap: _showSeriesList,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    Widget child = GestureDetector(
      behavior: .opaque,
      onTap: _showSeriesList,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      child: Text.rich(
        style: TextStyle(
          height: 1,
          fontSize: 14,
          color: colorScheme.onSurfaceVariant,
        ),
        strutStyle: const StrutStyle(height: 1, leading: 0, fontSize: 14),
        TextSpan(
          children: [
            TextSpan(text: config.label!),
            WidgetSpan(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              alignment: PlaceholderAlignment.middle,
=======
              alignment: .middle,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
              alignment: .middle,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              alignment: .middle,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              child: Icon(
                size: 18,
                Icons.keyboard_arrow_down,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
    if (_controller.reminder case final reminder?) {
      child = Row(
        spacing: 16,
        children: [
          child,
          Text(
            reminder,
            style: TextStyle(color: colorScheme.outline),
          ),
        ],
      );
    }
    return SliverFloatingHeaderWidget(
      backgroundColor: colorScheme.surface,
      child: Padding(
        padding: const .only(left: 14, bottom: 7),
        child: child,
      ),
    );
  }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  void _showSeriesList() {
    const kItemExtent = 44.0;
    const kPadding = 12.0;
    final number = _controller.number;
    final seriesList = _controller.seriesList!;
    final size = DeviceUtils.size;
    final padding = MediaQuery.viewPaddingOf(context);
    final width = min(
      min(
        size.width - padding.horizontal - 80,
        size.height - padding.vertical - 48,
      ),
      525.0,
    );
    final currIndex = seriesList.indexWhere((e) => e.number == number);
    final controller = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final position = controller.position;
      final offset = calcItemCenteredOffset(
        index: currIndex,
        itemCount: seriesList.length,
        extent: kItemExtent,
        viewportDimension: position.viewportDimension,
        padding: kPadding,
      );
      position.jumpTo(offset);
    });
    showDialog(
      context: context,
      builder: (context) => Dialog(
        clipBehavior: .hardEdge,
        child: SizedBox.square(
          dimension: width,
          child: ListView.builder(
            controller: controller,
            padding: const .symmetric(vertical: kPadding),
            itemCount: seriesList.length,
            itemExtent: kItemExtent,
            itemBuilder: (context, index) {
              final item = seriesList[index];
              final isCurr = index == currIndex;
              return ListTile(
                dense: true,
                minTileHeight: kItemExtent,
                enabled: !isCurr,
                onTap: () {
                  Get.back();
                  _controller
                    ..number = item.number!
                    ..onReload();
                },
                title: Text(
                  item.name!,
                  style: const TextStyle(fontSize: 14),
                ),
                trailing: isCurr ? const Icon(Icons.check, size: 20) : null,
                contentPadding: const .symmetric(horizontal: 16),
              );
            },
          ),
        ),
      ),
    ).whenComplete(controller.dispose);
  }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
}
