import 'package:PiliPlus/common/assets.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/common/widgets/custom_icon.dart';
import 'package:PiliPlus/common/widgets/dynamic_sliver_app_bar/dynamic_sliver_app_bar.dart';
import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/widgets/button/style.dart';
import 'package:PiliPlus/common/widgets/dynamic_sliver_app_bar/dynamic_sliver_app_bar.dart';
import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
import 'package:PiliPlus/common/widgets/icon/custom_icons.dart';
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
import 'package:PiliPlus/common/widgets/pair.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
import 'package:PiliPlus/common/widgets/selection_text.dart';
import 'package:PiliPlus/common/widgets/sliver/sliver_pinned_header.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/http/constants.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/common/image_type.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
import 'package:PiliPlus/http/constants.dart';
import 'package:PiliPlus/http/loading_state.dart';
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/models_new/dynamic/dyn_topic_feed/fold_card_item.dart';
import 'package:PiliPlus/models_new/dynamic/dyn_topic_feed/item.dart';
import 'package:PiliPlus/models_new/dynamic/dyn_topic_top/top_details.dart';
import 'package:PiliPlus/pages/common/fab_mixin.dart';
import 'package:PiliPlus/pages/dynamics/widgets/dynamic_panel.dart';
import 'package:PiliPlus/pages/dynamics_create/view.dart';
import 'package:PiliPlus/pages/dynamics_topic/controller.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/utils/extension/num_ext.dart';
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/extension/theme_ext.dart';
import 'package:PiliPlus/utils/global_data.dart';
import 'package:PiliPlus/utils/num_utils.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/share_utils.dart';
import 'package:PiliPlus/utils/theme_utils.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:PiliPlus/utils/waterfall.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:material_ui/material_ui.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:piliplus_share/resize_image/image.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:piliplus_share/resize_image/image.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:piliplus_share/resize_image/image.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

class DynTopicPage extends StatefulWidget {
  const DynTopicPage({super.key});

  @override
  State<DynTopicPage> createState() => _DynTopicPageState();
}

class _DynTopicPageState extends State<DynTopicPage>
    with DynMixin, SingleTickerProviderStateMixin, BaseFabMixin, FabMixin {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  late EdgeInsets padding;
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late ColorScheme colorScheme;
  final DynTopicController _controller = Get.put(
    DynTopicController(),
    tag: Utils.generateRandomString(8),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colorScheme = ColorScheme.of(context);
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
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
      body: refreshIndicator(
        onRefresh: _controller.onRefresh,
        child: fabAnimWrapper(
          child: CustomScrollView(
            controller: _controller.scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              Obx(
                () => _buildAppBar(
                  colorScheme,
                  padding,
                  _controller.topState.value,
                ),
              ),
=======
              Obx(() => _buildAppBar(_controller.topState.value)),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
              Obx(() => _buildAppBar(_controller.topState.value)),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              Obx(() => _buildAppBar(_controller.topState.value)),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              Obx(() {
                final allSortBy = _controller.topicSortByConf.value?.allSortBy;
                if (allSortBy != null && allSortBy.isNotEmpty) {
                  return SliverPinnedHeader(
                    backgroundColor: colorScheme.surface,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 12 + padding.left,
                        top: 6,
                        bottom: 6,
                      ),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                    child: ViewSafeArea.only(
                      left: true,
                      minLeft: 12,
                      minTop: 6,
                      minBottom: 6,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                      child: Builder(
                        builder: (context) {
                          return ToggleButtons(
                            fillColor: colorScheme.secondaryContainer,
                            selectedColor: colorScheme.onSecondaryContainer,
                            constraints: const BoxConstraints(
                              minWidth: 54,
                              minHeight: 24,
                            ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            borderRadius: const .all(.circular(25)),
                            onPressed: (index) {
                              _controller.onSort(allSortBy[index].sortBy!);
                              (context as Element).markNeedsBuild();
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                            tapTargetSize: .shrinkWrap,
                            borderRadius: const .all(.circular(25)),
                            onPressed: (index) {
                              _controller.onSort(allSortBy[index].sortBy!);
                              context.refresh();
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                            },
                            isSelected: allSortBy
                                .map((e) => e.sortBy == _controller.sortBy)
                                .toList(),
                            children: allSortBy.map((e) {
                              return Text(
                                e.sortName!,
                                style: const TextStyle(
                                  fontSize: 13,
                                  height: 1,
                                ),
                                strutStyle: const StrutStyle(
                                  height: 1,
                                  leading: 0,
                                  fontSize: 13,
                                ),
                                textScaler: TextScaler.noScaling,
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ),
                  );
                }
                return const SliverToBoxAdapter();
              }),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              SliverPadding(
                padding: EdgeInsets.only(
                  left: padding.left,
                  right: padding.right,
                  bottom: padding.bottom + 100,
                ),
=======
              ViewSliverSafeArea.all(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
              ViewSliverSafeArea.all(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              ViewSliverSafeArea.all(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                sliver: buildPage(
                  Obx(() => _buildBody(_controller.loadingState.value)),
                ),
              ),
            ],
          ),
        ),
      ),
      fab: SlideTransition(
        position: fabAnimation,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        child: Padding(
          padding: .only(
            right: kFloatingActionButtonMargin + padding.right,
            bottom: kFloatingActionButtonMargin + padding.bottom,
          ),
=======
        child: ViewSafeArea.fab(
          minRight: kFloatingActionButtonMargin,
          minBottom: kFloatingActionButtonMargin,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        child: ViewSafeArea.fab(
          minRight: kFloatingActionButtonMargin,
          minBottom: kFloatingActionButtonMargin,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        child: ViewSafeArea.fab(
          minRight: kFloatingActionButtonMargin,
          minBottom: kFloatingActionButtonMargin,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          child: FloatingActionButton.extended(
            onPressed: () {
              if (_controller.isLogin) {
                CreateDynPanel.onCreateDyn(
                  context,
                  topic: Pair(
                    first: int.parse(_controller.topicId),
                    second: _controller.topicName,
                  ),
                );
              } else {
                SmartDialog.showToast('账号未登录');
              }
            },
            icon: const Icon(CustomIcons.topic_tag, size: 20),
            label: const Text('参与话题'),
          ),
        ),
      ),
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildAppBar(
    ColorScheme colorScheme,
    EdgeInsets padding,
    LoadingState<TopDetails?> topState,
  ) {
    return switch (topState) {
      Loading() => const SliverAppBar(),
      Success(:final response) when response != null => DynamicSliverAppBar.medium(
        onPerformLayout: (value) => _controller.appbarOffset =
            value.height - kToolbarHeight - padding.top,
        title: IgnorePointer(child: Text(response.topicItem!.name)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: ResizeImage(
                width: MediaQuery.widthOf(context).cacheSize(context),
                const AssetImage(Assets.topicHeader),
              ),
              filterQuality: FilterQuality.low,
              fit: BoxFit.cover,
            ),
          ),
          padding: EdgeInsets.only(
            top: padding.top,
            left: 12 + padding.left,
            right: 12 + padding.right,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: kToolbarHeight,
                alignment: Alignment.centerLeft,
                margin: const EdgeInsets.only(left: 45, right: 78),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Get.toNamed(
                    '/member?mid=${response.topicCreator!.uid}',
                  ),
                  child: Row(
                    spacing: 10,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      NetworkImgLayer(
                        width: 28,
                        height: 28,
                        src: response.topicCreator!.face!,
                        type: ImageType.avatar,
                      ),
                      Flexible(
                        child: Text(
                          response.topicCreator!.name!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        ' 发起',
                        style: TextStyle(color: colorScheme.outline),
                      ),
                    ],
                  ),
                ),
              ),
              Text(
                response.topicItem!.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              SelectionText(
                response.topicItem!.description!,
                style: TextStyle(color: colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    '${NumUtils.numFormat(response.topicItem!.view)}浏览 · ${NumUtils.numFormat(response.topicItem!.discuss)}讨论',
                    style: TextStyle(
                      fontSize: 13,
                      color: colorScheme.outline,
                    ),
                  ),
                  const Spacer(),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        width: 1,
                        color: colorScheme.outline.withValues(alpha: 0.2),
                      ),
                      foregroundColor: _controller.isLike.value
                          ? null
                          : colorScheme.onSurfaceVariant,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: _controller.onLike,
                    icon: _controller.isLike.value
                        ? const Icon(FontAwesomeIcons.solidThumbsUp, size: 13)
                        : const Icon(FontAwesomeIcons.thumbsUp, size: 13),
                    label: Text(
                      NumUtils.numFormat(response.topicItem!.like),
                      style: const TextStyle(fontSize: 13),
                      textScaler: TextScaler.noScaling,
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        width: 1,
                        color: colorScheme.outline.withValues(alpha: 0.2),
                      ),
                      foregroundColor: _controller.isFav.value
                          ? null
                          : colorScheme.onSurfaceVariant,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      visualDensity: const .new(horizontal: -4, vertical: -4),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: _controller.onFav,
                    icon: _controller.isFav.value
                        ? const Icon(FontAwesomeIcons.solidStar, size: 13)
                        : const Icon(FontAwesomeIcons.star, size: 13),
                    label: Text(
                      NumUtils.numFormat(response.topicItem!.fav),
                      style: const TextStyle(fontSize: 13),
                      textScaler: TextScaler.noScaling,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ),
=======
=======
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  double? _appBarHeight;
  void _layoutCallback(double height, double topPadding) {
    _appBarHeight = height;
    _controller.appbarOffset = height - kToolbarHeight - topPadding;
  }

<<<<<<< HEAD
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _buildAppBar(LoadingState<TopDetails?> topState) {
    return switch (topState) {
      Loading() => const SliverAppBar(),
      Success(:final response) when response != null => DynamicSliverAppBar.medium(
<<<<<<< HEAD
<<<<<<< HEAD
        onPerformLayout: (value, padding) =>
            _controller.appbarOffset = value.height - kToolbarHeight - padding,
=======
        maxExtent: _appBarHeight,
        layoutCallback: _layoutCallback,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        maxExtent: _appBarHeight,
        layoutCallback: _layoutCallback,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        title: IgnorePointer(child: Text(response.topicItem!.name)),
        flexibleSpace: Stack(
          clipBehavior: .none,
          children: [
            Positioned.fill(
              child: ResizedImage.asset(
                fit: .cover,
                Assets.topicHeader,
                filterQuality: .low,
                gaplessPlayback: true,
              ),
            ),
            ViewSafeArea.horizontal(
              minLeft: 12,
              minRight: 12,
              top: true,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Container(
                    height: kToolbarHeight,
                    alignment: .centerLeft,
                    margin: const .only(left: 45, right: 78),
                    child: GestureDetector(
                      behavior: .opaque,
                      onTap: () => Get.toNamed(
                        '/member?mid=${response.topicCreator!.uid}',
                      ),
                      child: Row(
                        spacing: 10,
                        mainAxisSize: .min,
                        children: [
                          NetworkImgLayer(
                            width: 28,
                            height: 28,
                            src: response.topicCreator!.face!,
                            type: .avatar,
                          ),
                          Flexible(
                            child: Text(
                              response.topicCreator!.name!,
                              maxLines: 1,
                              overflow: .ellipsis,
                            ),
                          ),
                          Text(
                            ' 发起',
                            style: TextStyle(color: colorScheme.outline),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text(
                    response.topicItem!.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: .bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SelectionText(
                    response.topicItem!.description!,
                    style: TextStyle(color: colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        '${NumUtils.numFormat(response.topicItem!.view)}浏览 · ${NumUtils.numFormat(response.topicItem!.discuss)}讨论',
                        style: TextStyle(
                          fontSize: 13,
                          color: colorScheme.outline,
                        ),
                      ),
                      const Spacer(),
                      Obx(() {
                        final isLike = _controller.isLike.value;
                        WidgetStateProperty<Color>? overlayColor_;
                        WidgetStateProperty<Color>? foregroundColor;
                        if (!isLike) {
                          overlayColor_ = overlayColor(
                            colorScheme.onSurfaceVariant,
                          );
                          foregroundColor = WidgetStatePropertyAll(
                            colorScheme.onSurfaceVariant,
                          );
                        }
                        return OutlinedButton.icon(
                          style: ButtonStyle(
                            tapTargetSize: .shrinkWrap,
                            visualDensity: const .new(
                              horizontal: -4,
                              vertical: -4,
                            ),
                            side: WidgetStatePropertyAll(
                              BorderSide(
                                width: 1,
                                color: colorScheme.outline.withValues(
                                  alpha: 0.2,
                                ),
                              ),
                            ),
                            overlayColor: overlayColor_,
                            foregroundColor: foregroundColor,
                            padding: const WidgetStatePropertyAll(
                              .symmetric(horizontal: 10),
                            ),
                          ),
                          onPressed: _controller.onLike,
                          icon: _controller.isLike.value
                              ? const Icon(
                                  FontAwesomeIcons.solidThumbsUp,
                                  size: 13,
                                )
                              : const Icon(FontAwesomeIcons.thumbsUp, size: 13),
                          label: Text(
                            NumUtils.numFormat(response.topicItem!.like),
                            style: const TextStyle(fontSize: 13),
                            textScaler: TextScaler.noScaling,
                          ),
                        );
                      }),
                      const SizedBox(width: 10),
                      Obx(() {
                        final isFav = _controller.isFav.value;
                        WidgetStateProperty<Color>? overlayColor_;
                        WidgetStateProperty<Color>? foregroundColor;
                        if (!isFav) {
                          overlayColor_ = overlayColor(
                            colorScheme.onSurfaceVariant,
                          );
                          foregroundColor = WidgetStatePropertyAll(
                            colorScheme.onSurfaceVariant,
                          );
                        }
                        return OutlinedButton.icon(
                          style: ButtonStyle(
                            tapTargetSize: .shrinkWrap,
                            visualDensity: const .new(
                              horizontal: -4,
                              vertical: -4,
                            ),
                            side: WidgetStatePropertyAll(
                              BorderSide(
                                width: 1,
                                color: colorScheme.outline.withValues(
                                  alpha: 0.2,
                                ),
                              ),
                            ),
                            overlayColor: overlayColor_,
                            foregroundColor: foregroundColor,
                            padding: const WidgetStatePropertyAll(
                              .symmetric(horizontal: 10),
                            ),
                          ),
                          onPressed: _controller.onFav,
                          icon: _controller.isFav.value
                              ? const Icon(FontAwesomeIcons.solidStar, size: 13)
                              : const Icon(FontAwesomeIcons.star, size: 13),
                          label: Text(
                            NumUtils.numFormat(response.topicItem!.fav),
                            style: const TextStyle(fontSize: 13),
                            textScaler: TextScaler.noScaling,
                          ),
                        );
                      }),
                    ],
                  ),
                  const SizedBox(height: 6),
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
        actions: [
          IconButton(
            onPressed: () => ShareUtils.shareText(
              '${_controller.topicName} https://m.bilibili.com/topic-detail?topic_id=${_controller.topicId}',
            ),
            // https://www.bilibili.com/v/topic/detail?topic_id=${_controller.topicId}
            icon: const Icon(MdiIcons.share),
          ),
          PopupMenuButton(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  onTap: _controller.onFav,
                  child: Text(
                    '${_controller.isFav.value ? '取消' : ''}收藏',
                  ),
                ),
                PopupMenuItem(
                  child: const Text('举报'),
                  onTap: () {
                    if (!_controller.isLogin) {
                      SmartDialog.showToast('账号未登录');
                      return;
                    }
                    PageUtils.inAppWebview(
                      '${HttpString.baseUrl}/h5/topic-active/topic-report?topic_id=${_controller.topicId}&topic_name=${_controller.topicName}&${ThemeUtils.themeUrl(colorScheme.isDark)}',
                    );
                  },
                ),
              ];
            },
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            itemBuilder: (context) => [
              PopupMenuItem(
                onTap: _controller.onFav,
                child: Text(
                  '${_controller.isFav.value ? '取消' : ''}收藏',
                ),
              ),
              PopupMenuItem(
                child: const Text('举报'),
                onTap: () {
                  if (!_controller.isLogin) {
                    SmartDialog.showToast('账号未登录');
                    return;
                  }
                  PageUtils.inAppWebview(
                    '${HttpString.baseUrl}/h5/topic-active/topic-report?topic_id=${_controller.topicId}&topic_name=${_controller.topicName}&${ThemeUtils.themeUrl(colorScheme.isDark)}',
                  );
                },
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
          const SizedBox(width: 4),
        ],
      ),
      _ => SliverAppBar(
        pinned: true,
        title: Text(_controller.topicName),
      ),
    };
  }

  Widget _buildBody(LoadingState<List<TopicCardItem>?> loadingState) {
    return switch (loadingState) {
      Loading() => dynSkeleton,
      Success(:final response) =>
        response != null && response.isNotEmpty
            ? GlobalData().dynamicsWaterfallFlow
                  ? SliverMasonryGrid(
                      crossAxisSpacing: 4,
                      gridDelegate: dynGridDelegate,
                      delegate: SliverChildBuilderDelegate(
                        (context, index) => _itemBuilder(response, index),
                        childCount: response.length,
                      ),
                    )
                  : SliverList.builder(
                      itemBuilder: (context, index) =>
                          _itemBuilder(response, index),
                      itemCount: response.length,
                    )
            : HttpError(onReload: _controller.onReload),
      Error(:final errMsg) => HttpError(
        errMsg: errMsg,
        onReload: _controller.onReload,
      ),
    };
  }

  Widget _itemBuilder(List<TopicCardItem> list, int index) {
    if (index == list.length - 1) {
      _controller.onLoadMore();
    }

    final item = list[index];

    if (item.dynamicCardItem case final dynamicCardItem?) {
      return DynamicPanel(item: dynamicCardItem);
    }

    if (item.foldCardItem case final foldCardItem?) {
      return _buildFoldItem(foldCardItem);
    }

    return Text(item.topicType ?? 'err');
  }

  Widget _buildFoldItem(FoldCardItem item) {
    return Padding(
      padding: const .only(top: 12),
      child: Material(
        color: colorScheme.outline.withValues(alpha: .05),
        child: InkWell(
          onTap: _controller.topicFold,
          child: Padding(
            padding: const .symmetric(vertical: 10),
            child: Row(
              mainAxisSize: .min,
              mainAxisAlignment: .center,
              children: [
                Text(item.foldDesc!),
                const Icon(Icons.keyboard_arrow_right, size: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
