import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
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
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models_new/sub/sub/list.dart';
import 'package:PiliPlus/models_new/sub/sub_detail/data.dart';
import 'package:PiliPlus/models_new/sub/sub_detail/media.dart';
import 'package:PiliPlus/pages/common/page_order/page_order_btn_mixin.dart';
import 'package:PiliPlus/pages/subscription_detail/controller.dart';
import 'package:PiliPlus/pages/subscription_detail/widget/sub_video_card.dart';
import 'package:PiliPlus/utils/grid.dart';
import 'package:PiliPlus/utils/num_utils.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class SubDetailPage extends StatefulWidget {
  const SubDetailPage({super.key});

  @override
  State<SubDetailPage> createState() => _SubDetailPageState();

  static Future<void>? toSubDetailPage(
    int id, {
    String? heroTag,
    SubItemModel? subInfo,
  }) {
    return Get.toNamed(
      '/subDetail',
      arguments: {
        'id': id,
        'subInfo': subInfo,
        'heroTag': heroTag,
      },
    );
  }
}

class _SubDetailPageState extends State<SubDetailPage>
    with
        GridMixin,
        PageOrderBtnMixin<SubDetailPage, SubDetailData, SubDetailItemModel> {
  @override
  late final SubDetailController controller;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
  late ThemeData theme;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  late ThemeData theme;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  late ThemeData theme;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  void initState() {
    super.initState();
    controller = Get.put(
      SubDetailController(),
      tag: Utils.makeHeroTag(Get.parameters['id']),
    );
  }

  @override
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final padding = MediaQuery.viewPaddingOf(context);
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  void didChangeDependencies() {
    super.didChangeDependencies();
    theme = Theme.of(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return Material(
      color: theme.colorScheme.surface,
      child: refreshIndicator(
        onRefresh: controller.onRefresh,
        child: CustomScrollView(
          controller: controller.scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            _appBar(theme, padding),
            SliverPadding(
              padding: EdgeInsets.only(
                top: 7,
                left: padding.left,
                right: padding.right,
                bottom: padding.bottom + 100,
              ),
=======
            _appBar(),
            ViewSliverSafeArea.all(
              minTop: 7,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            _appBar(),
            ViewSliverSafeArea.all(
              minTop: 7,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            _appBar(),
            ViewSliverSafeArea.all(
              minTop: 7,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              sliver: Obx(
                () => _buildBody(controller.loadingState.value),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(LoadingState<List<SubDetailItemModel>?> loadingState) {
    return switch (loadingState) {
      Loading() => gridSkeleton,
      Success(:final response) =>
        response != null && response.isNotEmpty
            ? SliverGrid.builder(
                gridDelegate: gridDelegate,
                itemBuilder: (context, index) {
                  if (index == response.length - 1) {
                    controller.onLoadMore();
                  }
                  return SubVideoCardH(
                    videoItem: response[index],
                  );
                },
                itemCount: response.length,
              )
            : HttpError(onReload: controller.onReload),
      Error(:final errMsg) => HttpError(
        errMsg: errMsg,
        onReload: controller.onReload,
      ),
    };
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _appBar(ThemeData theme, EdgeInsets padding) {
    final info = controller.subInfo;
    if (info != null) return _buildAppBar(theme, padding, info);
    return Obx(() {
      return switch (controller.loadingState.value) {
        Loading() || Error() => const SliverAppBar(),
        Success() => _buildAppBar(
          theme,
          padding,
          controller.subInfo!,
        ),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _appBar() {
    final info = controller.subInfo;
    if (info != null) return _buildAppBar(info);
    return Obx(() {
      return switch (controller.loadingState.value) {
        Loading() || Error() => const SliverAppBar(),
        Success() => _buildAppBar(controller.subInfo!),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      };
    });
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildAppBar(ThemeData theme, EdgeInsets padding, SubItemModel info) {
=======
  Widget _buildAppBar(SubItemModel info) {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  Widget _buildAppBar(SubItemModel info) {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  Widget _buildAppBar(SubItemModel info) {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final style = TextStyle(
      height: 1,
      fontSize: 12.5,
      color: theme.colorScheme.outline,
    );
    Widget cover = NetworkImgLayer(
      width: 176,
      height: 110,
      src: info.cover,
    );
    if (controller.heroTag != null) {
      cover = Hero(
        tag: controller.heroTag!,
        child: cover,
      );
    }
    return SliverAppBar.medium(
      expandedHeight: kToolbarHeight + 132,
      pinned: true,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            info.title!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium,
          ),
          Text(
            '共${info.mediaCount}条视频',
            style: theme.textTheme.labelMedium,
          ),
        ],
      ),
      flexibleSpace: FlexibleSpaceBar(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        background: Container(
=======
        background: DecoratedBox(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        background: DecoratedBox(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        background: DecoratedBox(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: theme.dividerColor.withValues(alpha: 0.2),
              ),
            ),
          ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          padding: EdgeInsets.only(
            top: kToolbarHeight + padding.top + 10,
            left: 12 + padding.left,
            right: 12,
            bottom: 12,
          ),
          child: Row(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              cover,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        info.title!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () =>
                          Get.toNamed('/member?mid=${info.upper!.mid}'),
                      child: Text(
                        info.upper!.name!,
                        style: TextStyle(color: theme.colorScheme.primary),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('共${info.mediaCount}条视频', style: style),
                    const SizedBox(height: 4),
                    Text(
                      '${NumUtils.numFormat(info.viewCount ?? info.cntInfo?.play)}次播放',
                      style: style,
                    ),
                  ],
                ),
              ),
            ],
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          child: ViewSafeArea.only(
            top: true,
            left: true,
            minLeft: 12,
            minTop: kToolbarHeight + 10,
            minRight: 12,
            minBottom: 12,
            child: Row(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                cover,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          info.title!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Get.toNamed('/member?mid=${info.upper!.mid}'),
                        child: Text(
                          info.upper!.name!,
                          style: TextStyle(color: theme.colorScheme.primary),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('共${info.mediaCount}条视频', style: style),
                      const SizedBox(height: 4),
                      Text(
                        '${NumUtils.numFormat(info.viewCount ?? info.cntInfo?.play)}次播放',
                        style: style,
                      ),
                    ],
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
        ),
      ),
      actions: [pageOrderBtn, const SizedBox(width: 10)],
    );
  }
}
