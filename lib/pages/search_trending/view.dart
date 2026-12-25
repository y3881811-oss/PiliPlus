<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'dart:math';

=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/assets.dart';
import 'package:PiliPlus/common/widgets/flutter/list_tile.dart';
import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
import 'package:PiliPlus/common/widgets/loading_widget/loading_widget.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/common/widgets/sliver/trending_header.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
import 'package:PiliPlus/common/widgets/sliver/sliver_constrained_cross_axis.dart';
import 'package:PiliPlus/common/widgets/sliver/trending_header.dart';
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models_new/search/search_trending/list.dart';
import 'package:PiliPlus/pages/search_trending/controller.dart';
import 'package:PiliPlus/utils/color_utils.dart';
import 'package:PiliPlus/utils/extension/get_ext.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/utils/extension/size_ext.dart';
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart' hide ListTile;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:piliplus_share/resize_image/image.dart';

const _kMaxExtent = 640.0;
const _kHeaderRatio = 1125 / 528;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

class SearchTrendingPage extends StatefulWidget {
  const SearchTrendingPage({super.key});

  @override
  State<SearchTrendingPage> createState() => _SearchTrendingPageState();
}

class _SearchTrendingPageState extends State<SearchTrendingPage> {
  final _controller = Get.putOrFind(SearchTrendingController.new);

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  late double _offset;
  final RxDouble _scrollRatio = 0.0.obs;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final padding = MediaQuery.viewPaddingOf(context);
    final size = MediaQuery.sizeOf(context);
    final maxWidth = size.width - padding.horizontal;
    final width = size.isPortrait ? maxWidth : min(640.0, maxWidth * 0.6);
    final height = width * 528 / 1125;
    _offset = height - 56 - padding.top;
    return Material(
      child: Stack(
        children: [
          Padding(
            padding: .only(left: padding.left, right: padding.right),
            child: Center(
              child: SizedBox(
                width: width,
                child: refreshIndicator(
                  onRefresh: _controller.onRefresh,
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      TrendingHeader(
                        offset: _offset,
                        onScrollRatioChanged: _scrollRatio.call,
                        child: Image.asset(
                          width: width,
                          height: height,
                          gaplessPlayback: true,
                          cacheWidth: width.cacheSize(context),
                          Assets.trendingBanner,
                          filterQuality: .low,
                        ),
                      ),
                      SliverPadding(
                        padding: .only(bottom: padding.bottom + 100),
                        sliver: Obx(
                          () =>
                              _buildBody(theme, _controller.loadingState.value),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            right: 0,
            child: Obx(
              () {
                final scrollRatio = _scrollRatio.value;
                final flag = maxWidth > width || scrollRatio >= 0.5;
                return AppBar(
                  title: Opacity(
                    opacity: scrollRatio,
                    child: Text(
                      'bilibili热搜',
                      style: TextStyle(
                        color: flag ? null : Colors.white,
                      ),
                    ),
                  ),
                  backgroundColor: theme.colorScheme.surface.withValues(
                    alpha: scrollRatio,
                  ),
                  foregroundColor: flag ? null : Colors.white,
                  systemOverlayStyle: flag
                      ? null
                      : const SystemUiOverlayStyle(
                          statusBarBrightness: Brightness.dark,
                          statusBarIconBrightness: Brightness.light,
                        ),
                  shape: scrollRatio == 1
                      ? Border(
                          bottom: BorderSide(
                            color: theme.colorScheme.outline.withValues(
                              alpha: 0.1,
                            ),
                          ),
                        )
                      : null,
                );
              },
            ),
          ),
        ],
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  bool _isCentered = false;
  void _callback(bool isCentered) {
    if (_isCentered == isCentered) return;
    _isCentered = isCentered;
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollRatio.refresh());
  }

  final RxDouble _scrollRatio = 0.0.obs;

  late ColorScheme colorScheme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colorScheme = ColorScheme.of(context);
  }

  @override
  Widget build(BuildContext context) {
    return SimpleScaffold(
      extendBodyBehindAppBar: true,
      appBar: Obx(
        () {
          final scrollRatio = _scrollRatio.value;
          final flag = _isCentered || scrollRatio >= 0.5;
          return AppBar(
            title: Opacity(
              opacity: scrollRatio,
              child: Text(
                'bilibili热搜',
                style: flag ? null : const TextStyle(color: Colors.white),
              ),
            ),
            backgroundColor: colorScheme.surface.withValues(alpha: scrollRatio),
            foregroundColor: flag ? null : Colors.white,
            systemOverlayStyle: flag
                ? null
                : const SystemUiOverlayStyle(
                    statusBarBrightness: .dark,
                    statusBarIconBrightness: .light,
                  ),
            shape: scrollRatio == 1
                ? Border(
                    bottom: BorderSide(
                      color: colorScheme.outline.withValues(alpha: 0.1),
                    ),
                  )
                : null,
          );
        },
      ),
      body: refreshIndicator(
        onRefresh: _controller.onRefresh,
        child: CustomScrollView(
          slivers: [
            CenteredSliverConstrainedCrossAxis(
              callback: _callback,
              maxExtent: _kMaxExtent,
              sliver: ViewSliverSafeArea.all(
                sliver: SliverMainAxisGroup(
                  slivers: [
                    Builder(
                      builder: (context) => TrendingHeader(
                        offset:
                            kToolbarHeight +
                            MediaQuery.viewPaddingOf(context).top,
                        onScrollRatioChanged: _scrollRatio.call,
                        child: AspectRatio(
                          aspectRatio: _kHeaderRatio,
                          child: ResizedImage.asset(
                            filterQuality: .low,
                            Assets.trendingBanner,
                            gaplessPlayback: true,
                          ),
                        ),
                      ),
                    ),
                    Obx(() => _buildBody(_controller.loadingState.value)),
                  ],
                ),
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

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildBody(
    ThemeData theme,
    LoadingState<List<SearchTrendingItemModel>?> loadingState,
  ) {
    switch (loadingState) {
      case Loading():
=======
  Widget _buildBody(LoadingState<List<SearchTrendingItemModel>?> loadingState) {
    switch (loadingState) {
      case Loading _:
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  Widget _buildBody(LoadingState<List<SearchTrendingItemModel>?> loadingState) {
    switch (loadingState) {
      case Loading _:
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  Widget _buildBody(LoadingState<List<SearchTrendingItemModel>?> loadingState) {
    switch (loadingState) {
      case Loading _:
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        return linearLoading;
      case Success(:final response):
        if (response != null && response.isNotEmpty) {
          final divider = Divider(
            height: 1,
            indent: 48,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            color: theme.colorScheme.outline.withValues(alpha: 0.1),
=======
            color: colorScheme.outline.withValues(alpha: 0.1),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            color: colorScheme.outline.withValues(alpha: 0.1),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            color: colorScheme.outline.withValues(alpha: 0.1),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          );
          return SliverList.separated(
            itemCount: response.length,
            itemBuilder: (context, index) {
              final item = response[index];
              return ListTile(
                dense: true,
                onTap: () => Get.toNamed(
                  '/searchResult',
                  parameters: {'keyword': item.keyword},
                ),
                leading: index < _controller.topCount
                    ? const Icon(
                        size: 17,
                        Icons.vertical_align_top_outlined,
                        color: Color(0xFFd1403e),
                      )
                    : Text(
                        '${index + 1 - _controller.topCount}',
                        style: TextStyle(
                          fontWeight: .bold,
                          color: ColourUtils.index2Color(
                            index - _controller.topCount,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                            theme.colorScheme.outline,
=======
                            colorScheme.outline,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                            colorScheme.outline,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                            colorScheme.outline,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                          ),
                          fontSize: 17,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                title: Row(
                  children: [
                    Flexible(
                      child: Text(
                        item.showName,
                        maxLines: 1,
                        overflow: .ellipsis,
                        strutStyle: const StrutStyle(height: 1, leading: 0),
                        style: const TextStyle(height: 1, fontSize: 15),
                      ),
                    ),
                    if (item.icon?.isNotEmpty == true) ...[
                      const SizedBox(width: 4),
                      CachedNetworkImage(
                        height: 16,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                        memCacheHeight: 16.cacheSize(context),
                        imageUrl: ImageUtils.thumbnailUrl(item.icon!),
                        placeholder: (_, _) => const SizedBox.shrink(),
=======
                        isCacheWidth: false,
                        gaplessPlayback: true,
                        imageUrl: ImageUtils.thumbnailUrl(item.icon!),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                        isCacheWidth: false,
                        gaplessPlayback: true,
                        imageUrl: ImageUtils.thumbnailUrl(item.icon!),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                        isCacheWidth: false,
                        gaplessPlayback: true,
                        imageUrl: ImageUtils.thumbnailUrl(item.icon!),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                      ),
                    ] else if (item.showLiveIcon == true) ...[
                      const SizedBox(width: 4),
                      Image.asset(
                        Assets.livingRect,
                        width: 51,
                        height: 16,
                        cacheHeight: 16.cacheSize(context),
                      ),
                    ],
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) => divider,
          );
        }
        return HttpError(onReload: _controller.onReload);
      case Error(:final errMsg):
        return HttpError(
          errMsg: errMsg,
          onReload: _controller.onReload,
        );
    }
  }
}
