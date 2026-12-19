import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
<<<<<<< HEAD
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/common/image_type.dart';
=======
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
import 'package:PiliPlus/http/loading_state.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
import 'package:PiliPlus/models_new/music/bgm_recommend_list.dart';
import 'package:PiliPlus/pages/music/video/controller.dart';
import 'package:PiliPlus/pages/music/widget/music_video_card_h.dart';
import 'package:PiliPlus/utils/extension/get_ext.dart';
import 'package:PiliPlus/utils/grid.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class MusicRecommendPage extends StatefulWidget {
  const MusicRecommendPage({super.key});

  @override
  State<MusicRecommendPage> createState() => _MusicRecommendPageState();
}

class _MusicRecommendPageState extends State<MusicRecommendPage>
    with GridMixin {
  final MusicRecommendController _controller = Get.putOrFind(
    MusicRecommendController.new,
    tag: (Get.arguments as MusicRecommendArgs).id,
  );

<<<<<<< HEAD
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final padding = MediaQuery.viewPaddingOf(context);
    return Material(
      color: theme.colorScheme.surface,
=======
  late ColorScheme colorScheme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colorScheme = ColorScheme.of(context);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
      child: refreshIndicator(
        onRefresh: _controller.onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
<<<<<<< HEAD
            _buildAppBar(theme, padding),
            SliverPadding(
              padding: EdgeInsets.only(
                top: 7,
                left: padding.left,
                right: padding.right,
                bottom: padding.bottom + 100,
              ),
=======
            _buildAppBar(),
            ViewSliverSafeArea.all(
              minTop: 7,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
              sliver: Obx(
                () => _buildBody(_controller.loadingState.value),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(LoadingState<List<BgmRecommend>?> loadingState) {
    return switch (loadingState) {
      Loading() => gridSkeleton,
      Success(:final response) =>
        response != null && response.isNotEmpty
            ? SliverGrid.builder(
                gridDelegate: gridDelegate,
                itemBuilder: (context, index) =>
                    MusicVideoCardH(videoItem: response[index]),
                itemCount: response.length,
              )
            : HttpError(onReload: _controller.onReload),
      Error(:final errMsg) => HttpError(
        errMsg: errMsg,
        onReload: _controller.onReload,
      ),
    };
  }

<<<<<<< HEAD
  Widget _buildAppBar(ThemeData theme, EdgeInsets padding) {
=======
  Widget _buildAppBar() {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
    final info = _controller.musicDetail;
    return SliverAppBar(
      pinned: true,
      title: Row(
        spacing: 12,
        children: [
          NetworkImgLayer(
            width: 40,
            height: 40,
            src: info.mvCover,
<<<<<<< HEAD
            type: ImageType.avatar,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
=======
            type: .avatar,
          ),
          Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .start,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
            children: [
              Text(
                info.musicTitle!,
                maxLines: 1,
<<<<<<< HEAD
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium,
              ),
              Obx(() {
                final count = _controller.loadingState.value.dataOrNull?.length;
                return count == null
                    ? const SizedBox.shrink()
                    : Text(
                        '共$count条视频',
                        style: theme.textTheme.labelMedium,
                      );
              }),
=======
                overflow: .ellipsis,
                style: const TextStyle(fontSize: 16),
              ),
              Obx(_countBuilder),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
            ],
          ),
        ],
      ),
    );
  }
<<<<<<< HEAD
=======

  Widget _countBuilder() {
    final count = _controller.loadingState.value.dataOrNull?.length;
    return count == null
        ? const SizedBox.shrink()
        : Text('共$count条视频', style: const TextStyle(fontSize: 12));
  }
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
}
