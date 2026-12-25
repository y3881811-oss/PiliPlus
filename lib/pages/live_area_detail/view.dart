import 'package:PiliPlus/common/widgets/button/icon_button.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
import 'package:PiliPlus/common/widgets/scroll_physics.dart' show tabBarView;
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
import 'package:PiliPlus/models/common/image_type.dart';
import 'package:PiliPlus/models_new/live/live_area_list/area_item.dart';
import 'package:PiliPlus/pages/live_area_detail/child/controller.dart';
import 'package:PiliPlus/pages/live_area_detail/child/view.dart';
import 'package:PiliPlus/pages/live_area_detail/controller.dart';
import 'package:PiliPlus/pages/live_search/view.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:material_ui/material_ui.dart';

class LiveAreaDetailPage extends StatefulWidget {
  const LiveAreaDetailPage({
    super.key,
    required this.areaId,
    required this.parentAreaId,
    required this.parentName,
  });

  final dynamic areaId;
  final dynamic parentAreaId;
  final String parentName;

  @override
  State<LiveAreaDetailPage> createState() => _LiveAreaDetailPageState();
}

class _LiveAreaDetailPageState extends State<LiveAreaDetailPage> {
  late final LiveAreaDetailController _controller;

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late ThemeData theme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    theme = Theme.of(context);
  }

<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  @override
  void initState() {
    super.initState();
    _controller = Get.put(
      LiveAreaDetailController(widget.areaId?.toString(), widget.parentAreaId),
    );
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final ThemeData theme = Theme.of(context);
    final padding = MediaQuery.viewPaddingOf(context);
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return SimpleScaffold(
      appBar: AppBar(
        title: Text(widget.parentName),
        actions: [
          IconButton(
            onPressed: () => Get.to(const LiveSearchPage()),
            icon: const Icon(Icons.search),
          ),
          const SizedBox(width: 16),
        ],
      ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      body: Padding(
        padding: EdgeInsets.only(left: padding.left, right: padding.right),
        child: Obx(
          () =>
              _buildBody(theme, padding.bottom, _controller.loadingState.value),
        ),
=======
      body: ViewSafeArea.horizontal(
        child: Obx(() => _buildBody(_controller.loadingState.value)),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      body: ViewSafeArea.horizontal(
        child: Obx(() => _buildBody(_controller.loadingState.value)),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      body: ViewSafeArea.horizontal(
        child: Obx(() => _buildBody(_controller.loadingState.value)),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      ),
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildBody(
    ThemeData theme,
    double bottom,
    LoadingState<List<AreaItem>?> loadingState,
  ) {
=======
  Widget _buildBody(LoadingState<List<AreaItem>?> loadingState) {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  Widget _buildBody(LoadingState<List<AreaItem>?> loadingState) {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  Widget _buildBody(LoadingState<List<AreaItem>?> loadingState) {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return switch (loadingState) {
      Loading() => const SizedBox.shrink(),
      Success(:final response) =>
        response != null && response.isNotEmpty
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TabBar(
                          dividerHeight: 0,
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          dividerColor: Colors.transparent,
                          controller: _controller.tabController,
                          tabs: response
                              .map((e) => Tab(text: e.name ?? ''))
                              .toList(),
                          onTap: (index) {
                            try {
                              if (!_controller.tabController!.indexIsChanging) {
                                final item = response[index];
                                Get.find<LiveAreaChildController>(
                                  tag: '${item.id}${item.parentId}',
                                ).animateToTop();
                              }
                            } catch (_) {}
                          },
                        ),
                      ),
                      iconButton(
                        iconSize: 20,
                        tooltip:
                            '切换${_controller.showFirstFrame ? '封面' : '首帧'}',
                        icon: _controller.showFirstFrame
                            ? const Icon(MdiIcons.alphaFBox)
                            : const Icon(MdiIcons.image),
                        onPressed: () {
                          _controller.showFirstFrame =
                              !_controller.showFirstFrame;
                          setState(() {});
                        },
                      ),
                      iconButton(
                        iconSize: 20,
                        tooltip: '显示菜单',
                        icon: const Icon(Icons.menu),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                        onPressed: () =>
                            _showTags(context, theme, bottom, response),
=======
                        onPressed: () => _showTags(response),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                        onPressed: () => _showTags(response),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                        onPressed: () => _showTags(response),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                      ),
                    ],
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: tabBarView(
                      controller: _controller.tabController,
                      children: response
                          .map(
                            (e) => LiveAreaChildPage(
                              areaId: e.id,
                              parentAreaId: e.parentId,
                              showFirstFrame: _controller.showFirstFrame,
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              )
            : LiveAreaChildPage(
                areaId: widget.areaId,
                parentAreaId: widget.parentAreaId,
                showFirstFrame: _controller.showFirstFrame,
              ),
      Error() => LiveAreaChildPage(
        areaId: widget.areaId,
        parentAreaId: widget.parentAreaId,
        showFirstFrame: _controller.showFirstFrame,
      ),
    };
  }

  Widget _tagItem({
    required ThemeData theme,
    required AreaItem item,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          NetworkImgLayer(
            width: 45,
            height: 45,
            src: item.pic,
            type: ImageType.emote,
          ),
          const SizedBox(height: 4),
          Text(
            item.name!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  void _showTags(
    BuildContext context,
    ThemeData theme,
    double bottom,
    List<AreaItem> list,
  ) {
=======
  void _showTags(List<AreaItem> list) {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  void _showTags(List<AreaItem> list) {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  void _showTags(List<AreaItem> list) {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (_) {
        return DraggableScrollableSheet(
          minChildSize: 0,
          maxChildSize: 1,
          initialChildSize: 1,
          snap: true,
          expand: false,
          snapSizes: const [1],
          builder: (_, scrollController) {
            return Column(
              children: [
                AppBar(
                  centerTitle: true,
                  backgroundColor: Colors.transparent,
                  automaticallyImplyLeading: false,
                  title: Text(widget.parentName),
                  actions: [
                    IconButton(
                      onPressed: Get.back,
                      icon: const Icon(Icons.clear),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
                Expanded(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  child: GridView.builder(
                    controller: scrollController,
                    padding: EdgeInsets.only(
                      top: 12,
                      bottom: bottom + 100,
                    ),
                    itemCount: list.length,
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 100,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          mainAxisExtent: 80,
                        ),
                    itemBuilder: (_, index) {
                      return _tagItem(
                        theme: theme,
                        item: list[index],
                        onTap: () {
                          Get.back();
                          _controller.tabController?.index = index;
                        },
                      );
                    },
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  child: CustomScrollView(
                    controller: scrollController,
                    slivers: [
                      ViewSliverSafeArea.bottom(
                        minTop: 12,
                        sliver: SliverGrid.builder(
                          itemCount: list.length,
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 100,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                mainAxisExtent: 80,
                              ),
                          itemBuilder: (_, index) {
                            return _tagItem(
                              theme: theme,
                              item: list[index],
                              onTap: () {
                                Get.back();
                                _controller.tabController?.index = index;
                              },
                            );
                          },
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
                ),
              ],
            );
          },
        );
      },
    );
  }
}
