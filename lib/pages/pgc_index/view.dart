import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/animated_height.dart';
import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
import 'package:PiliPlus/common/widgets/loading_widget/loading_widget.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/common/widgets/self_sized_horizontal_list.dart';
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
import 'package:PiliPlus/models_new/pgc/pgc_index_condition/data.dart';
import 'package:PiliPlus/models_new/pgc/pgc_index_condition/sort.dart';
import 'package:PiliPlus/models_new/pgc/pgc_index_condition/value.dart';
import 'package:PiliPlus/models_new/pgc/pgc_index_result/list.dart';
import 'package:PiliPlus/pages/pgc_index/controller.dart';
import 'package:PiliPlus/pages/pgc_index/widgets/pgc_card_v_pgc_index.dart';
import 'package:PiliPlus/pages/search/widgets/search_text.dart';
import 'package:PiliPlus/utils/grid.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class PgcIndexPage extends StatefulWidget {
  const PgcIndexPage({super.key, this.indexType});

  final int? indexType;

  @override
  State<PgcIndexPage> createState() => _PgcIndexPageState();
}

class _PgcIndexPageState extends State<PgcIndexPage>
    with AutomaticKeepAliveClientMixin {
  late final PgcIndexController _ctr;

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late double tagHeight;
  late ColorScheme colorScheme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colorScheme = ColorScheme.of(context);
    tagHeight = MediaQuery.textScalerOf(context).scale(14) + 2 * 6;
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
    _ctr = Get.put(
      PgcIndexController(widget.indexType),
      tag: widget.indexType.toString(),
    );
  }

  @override
  bool get wantKeepAlive => widget.indexType != null;

  @override
  Widget build(BuildContext context) {
    super.build(context);
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final theme = Theme.of(context);
    return widget.indexType == null
        ? SimpleScaffold(
            appBar: AppBar(title: const Text('索引')),
            body: Obx(() => _buildBody(theme, _ctr.conditionState.value)),
          )
        : Obx(() => _buildBody(theme, _ctr.conditionState.value));
  }

  Widget _buildBody(
    ThemeData theme,
    LoadingState<PgcIndexConditionData> loadingState,
  ) {
    final padding = MediaQuery.viewPaddingOf(context);
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return widget.indexType == null
        ? SimpleScaffold(
            appBar: AppBar(title: const Text('索引')),
            body: Obx(() => _buildBody(_ctr.conditionState.value)),
          )
        : Obx(() => _buildBody(_ctr.conditionState.value));
  }

  Widget _buildBody(LoadingState<PgcIndexConditionData> loadingState) {
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return switch (loadingState) {
      Loading() => m3eLoading,
      Success(:final response) => Builder(
        builder: (context) {
          int count =
              (response.order?.isNotEmpty == true ? 1 : 0) +
              (response.filter?.length ?? 0);
          if (count == 0) return const SizedBox.shrink();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          return Padding(
            padding: EdgeInsets.only(left: padding.left, right: padding.right),
=======
          return ViewSafeArea.horizontal(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
          return ViewSafeArea.horizontal(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          return ViewSafeArea.horizontal(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            child: CustomScrollView(
              controller: _ctr.scrollController,
              slivers: [
                if (widget.indexType != null)
                  const SliverToBoxAdapter(child: SizedBox(height: 12)),
                SliverToBoxAdapter(
                  child: count > 5
                      ? Obx(
                          () => AnimatedHeightWidget(
                            curve: Curves.easeInOut,
                            expand: _ctr.isExpand.value,
                            duration: const Duration(milliseconds: 200),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                            child: _buildSortsWidget(theme, count, response),
                          ),
                        )
                      : _buildSortsWidget(theme, count, response),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(
                    left: Style.safeSpace,
                    right: Style.safeSpace,
                    top: 12,
                    bottom: padding.bottom + 100,
                  ),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                            child: _buildSortsWidget(count, response),
                          ),
                        )
                      : _buildSortsWidget(count, response),
                ),
                ViewSliverSafeArea.bottom(
                  minLeft: Style.safeSpace,
                  minTop: Style.safeSpace,
                  minRight: Style.safeSpace,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  sliver: Obx(() => _buildList(_ctr.loadingState.value)),
                ),
              ],
            ),
          );
        },
      ),
      Error(:final errMsg) => scrollErrorWidget(
        errMsg: errMsg,
        onReload: () => _ctr
          ..conditionState.value = LoadingState.loading()
          ..getPgcIndexCondition(),
      ),
    };
  }

  Widget _buildSortWidget(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    ThemeData theme,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    int index,
    PgcIndexConditionData data,
    Object item,
    Map<String, dynamic> indexParams,
  ) {
    final String text;
    final String key;
    final String? value;
    final bool isCurr;

    if (item is PgcConditionOrder) {
      text = item.name!;
      key = 'order';
      value = item.field;
      isCurr = indexParams[key] == item.field;
    } else if (item is PgcConditionValue) {
      text = item.name!;
      if (data.order?.isNotEmpty == true) index -= 1;
      key = data.filter![index].field!;
      value = item.keyword;
      isCurr = indexParams[key] == item.keyword;
    } else {
      throw UnsupportedError(item.toString());
    }

    return SearchText(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      bgColor: isCurr
          ? theme.colorScheme.secondaryContainer
          : Colors.transparent,
      textColor: isCurr
          ? theme.colorScheme.onSecondaryContainer
          : theme.colorScheme.onSurfaceVariant,
      text: text,
      padding: const .symmetric(horizontal: 6, vertical: 3),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      height: 1,
      bgColor: isCurr ? colorScheme.secondaryContainer : Colors.transparent,
      textColor: isCurr
          ? colorScheme.onSecondaryContainer
          : colorScheme.onSurfaceVariant,
      text: text,
      padding: const .all(6),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      onTap: (_) => _ctr
        ..indexParams[key] = value
        ..onReload(),
    );
  }

  Widget _buildSortsWidget(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    ThemeData theme,
    int count,
    PgcIndexConditionData data,
  ) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    int count,
    PgcIndexConditionData data,
  ) => Column(
    mainAxisSize: .min,
    crossAxisAlignment: .start,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    children: [
      ...List.generate(
        count > 5
            ? _ctr.isExpand.value
                  ? count
                  : count ~/ 2
            : count,
        (index) {
          final isFirst = index == 0;
          List? item = data.order?.isNotEmpty == true
              ? isFirst
                    ? data.order
                    : data.filter![index - 1].values
              : data.filter![index].values;
          if (item != null && item.isNotEmpty) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            return Obx(() {
              // ignore: invalid_use_of_protected_member
              final indexParams = _ctr.indexParams.value;
              return SelfSizedHorizontalList(
                padding: isFirst
                    ? const .symmetric(horizontal: 12)
                    : const .fromLTRB(12, 10, 12, 0),
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, childIndex) => _buildSortWidget(
                  theme,
                  index,
                  data,
                  item[childIndex],
                  indexParams,
                ),
                itemCount: item.length,
              );
            });
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            return SizedBox(
              height: isFirst ? tagHeight : tagHeight + 10,
              child: Obx(() {
                // ignore: invalid_use_of_protected_member
                final indexParams = _ctr.indexParams.value;
                return ListView.separated(
                  scrollDirection: .horizontal,
                  padding: isFirst
                      ? const .symmetric(horizontal: 12)
                      : const .fromLTRB(12, 10, 12, 0),
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, childIndex) => _buildSortWidget(
                    index,
                    data,
                    item[childIndex],
                    indexParams,
                  ),
                  itemCount: item.length,
                );
              }),
            );
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          }
          return const SizedBox.shrink();
        },
      ),
      if (count > 5) ...[
        const SizedBox(height: 8),
        GestureDetector(
          behavior: .opaque,
          onTap: _ctr.isExpand.toggle,
          child: Center(
            child: Row(
              mainAxisSize: .min,
              children: [
                Text(
                  _ctr.isExpand.value ? '收起' : '展开',
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  style: TextStyle(color: theme.colorScheme.outline),
=======
                  style: TextStyle(color: colorScheme.outline),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                  style: TextStyle(color: colorScheme.outline),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                  style: TextStyle(color: colorScheme.outline),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                ),
                Icon(
                  _ctr.isExpand.value
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  color: theme.colorScheme.outline,
=======
                  color: colorScheme.outline,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                  color: colorScheme.outline,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                  color: colorScheme.outline,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                ),
              ],
            ),
          ),
        ),
      ],
    ],
  );

  late final gridDelegate = SliverGridDelegateWithExtentAndRatio(
    mainAxisSpacing: Style.cardSpace,
    crossAxisSpacing: Style.cardSpace,
    maxCrossAxisExtent: Grid.smallCardWidth * 0.6,
    childAspectRatio: 0.75,
    mainAxisExtent: MediaQuery.textScalerOf(context).scale(50),
  );

  Widget _buildList(LoadingState<List<PgcIndexItem>?> loadingState) {
    return switch (loadingState) {
      Loading() => linearLoading,
      Success(:final response) =>
        response != null && response.isNotEmpty
            ? SliverGrid.builder(
                gridDelegate: gridDelegate,
                itemBuilder: (context, index) {
                  if (index == response.length - 1) {
                    _ctr.onLoadMore();
                  }
                  return PgcCardVPgcIndex(item: response[index]);
                },
                itemCount: response.length,
              )
            : HttpError(onReload: _ctr.onReload),
      Error(:final errMsg) => HttpError(
        errMsg: errMsg,
        onReload: _ctr.onReload,
      ),
    };
  }
}
