import 'package:PiliPlus/common/skeleton/fav_pgc_item.dart';
import 'package:PiliPlus/common/sliver_single_child_delegate.dart';
import 'package:PiliPlus/common/widgets/button/icon_button.dart';
import 'package:PiliPlus/common/widgets/dialog/dialog.dart';
import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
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
import 'package:PiliPlus/models_new/fav/fav_pgc/list.dart';
import 'package:PiliPlus/pages/fav/pgc/controller.dart';
import 'package:PiliPlus/pages/fav/pgc/pgc_layout.dart';
import 'package:PiliPlus/pages/fav/pgc/widget/item.dart';
import 'package:PiliPlus/utils/grid.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class FavPgcChildPage extends StatefulWidget {
  const FavPgcChildPage({
    super.key,
    required this.type,
    required this.followStatus,
  });

  final int type;
  final int followStatus;

  @override
  State<FavPgcChildPage> createState() => _FavPgcChildPageState();
}

class _FavPgcChildPageState extends State<FavPgcChildPage>
    with AutomaticKeepAliveClientMixin, GridMixin {
  late final FavPgcController _favPgcController;

  @override
  void initState() {
    super.initState();
    _favPgcController = Get.put(
      FavPgcController(widget.type, widget.followStatus),
      tag: '${widget.type}${widget.followStatus}',
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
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
    return PgcLayout(
      body: refreshIndicator(
        onRefresh: _favPgcController.onRefresh,
        child: CustomScrollView(
          controller: _favPgcController.scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            SliverPadding(
              padding: EdgeInsets.only(bottom: padding.bottom + 100),
=======
            ViewSliverSafeArea.bottom(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            ViewSliverSafeArea.bottom(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            ViewSliverSafeArea.bottom(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              sliver: Obx(
                () => _buildBody(_favPgcController.loadingState.value),
              ),
            ),
          ],
        ),
      ),
      toolbar: Obx(
        () => AnimatedSlide(
          offset: _favPgcController.enableMultiSelect.value
              ? const Offset(0, -1)
              : Offset.zero,
          duration: const Duration(milliseconds: 150),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          child: Container(
            padding: .only(bottom: padding.bottom),
=======
          child: DecoratedBox(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
          child: DecoratedBox(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          child: DecoratedBox(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            decoration: BoxDecoration(
              color: theme.colorScheme.onInverseSurface,
              border: Border(
                top: BorderSide(
                  width: 0.5,
                  color: theme.colorScheme.outline.withValues(alpha: 0.5),
                ),
              ),
            ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            child: Row(
              children: [
                const SizedBox(width: 16),
                iconButton(
                  size: 32,
                  tooltip: '取消',
                  context: context,
                  icon: const Icon(Icons.clear),
                  onPressed: _favPgcController.onDisable,
                ),
                const SizedBox(width: 12),
                Obx(
                  () => Checkbox(
                    value: _favPgcController.allSelected.value,
                    onChanged: (value) {
                      _favPgcController.handleSelect(
                        checked: !_favPgcController.allSelected.value,
                        disableSelect: false,
                      );
                    },
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _favPgcController.handleSelect(
                    checked: !_favPgcController.allSelected.value,
                    disableSelect: false,
                  ),
                  child: const Padding(
                    padding: EdgeInsets.only(
                      top: 14,
                      bottom: 14,
                      right: 12,
                    ),
                    child: Text('全选'),
                  ),
                ),
                const Spacer(),
                ...const [
                      (followStatus: 1, title: '想看'),
                      (followStatus: 2, title: '在看'),
                      (followStatus: 3, title: '看过'),
                    ]
                    .where(
                      (item) => item.followStatus != widget.followStatus,
                    )
                    .map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            if (_favPgcController.checkedCount != 0) {
                              _favPgcController.onUpdateList(
                                item.followStatus,
                              );
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 5,
                            ),
                            child: Text(
                              '标记为${item.title}',
                              style: TextStyle(
                                color: theme.colorScheme.onSurfaceVariant,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            child: ViewSafeArea.bottom(
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  iconButton(
                    size: 32,
                    tooltip: '取消',
                    context: context,
                    icon: const Icon(Icons.clear),
                    onPressed: _favPgcController.onDisable,
                  ),
                  const SizedBox(width: 12),
                  Obx(
                    () => Checkbox(
                      value: _favPgcController.allSelected.value,
                      onChanged: (value) {
                        _favPgcController.handleSelect(
                          checked: !_favPgcController.allSelected.value,
                          disableSelect: false,
                        );
                      },
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _favPgcController.handleSelect(
                      checked: !_favPgcController.allSelected.value,
                      disableSelect: false,
                    ),
                    child: const Padding(
                      padding: EdgeInsets.only(
                        top: 14,
                        bottom: 14,
                        right: 12,
                      ),
                      child: Text('全选'),
                    ),
                  ),
                  const Spacer(),
                  ...const [
                        (followStatus: 1, title: '想看'),
                        (followStatus: 2, title: '在看'),
                        (followStatus: 3, title: '看过'),
                      ]
                      .where(
                        (item) => item.followStatus != widget.followStatus,
                      )
                      .map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(left: 25),
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              if (_favPgcController.checkedCount != 0) {
                                _favPgcController.onUpdateList(
                                  item.followStatus,
                                );
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 5,
                              ),
                              child: Text(
                                '标记为${item.title}',
                                style: TextStyle(
                                  color: theme.colorScheme.onSurfaceVariant,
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
                        ),
                      ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                    ),
                const SizedBox(width: 20),
              ],
=======
                  const SizedBox(width: 20),
                ],
              ),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                  const SizedBox(width: 20),
                ],
              ),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                  const SizedBox(width: 20),
                ],
              ),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(LoadingState<List<FavPgcItemModel>?> loadingState) {
    return switch (loadingState) {
      Loading() => SliverGrid(
        gridDelegate: gridDelegate,
        delegate: const SliverSingleChildDelegate(
          count: 10,
          child: FavPgcItemSkeleton(),
        ),
      ),
      Success(:final response) =>
        response != null && response.isNotEmpty
            ? SliverGrid.builder(
                gridDelegate: gridDelegate,
                itemBuilder: (context, index) {
                  if (index == response.length - 1) {
                    _favPgcController.onLoadMore();
                  }
                  final item = response[index];
                  return FavPgcItem(
                    item: item,
                    ctr: _favPgcController,
                    onSelect: () => _favPgcController.onSelect(item),
                    onUpdateStatus: () => showPgcFollowDialog(
                      context: context,
                      type: widget.type == 0 ? '追番' : '追剧',
                      followStatus: widget.followStatus,
                      onUpdateStatus: (followStatus) {
                        if (followStatus == -1) {
                          _favPgcController.pgcDel(
                            index,
                            item.seasonId,
                          );
                        } else {
                          _favPgcController.onUpdate(
                            index,
                            followStatus,
                            item.seasonId,
                          );
                        }
                      },
                    ),
                  );
                },
                itemCount: response.length,
              )
            : HttpError(onReload: _favPgcController.onReload),
      Error(:final errMsg) => HttpError(
        errMsg: errMsg,
        onReload: _favPgcController.onReload,
      ),
    };
  }

  @override
  bool get wantKeepAlive => true;
}
