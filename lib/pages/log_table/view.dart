import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
import 'package:PiliPlus/common/widgets/loading_widget/loading_widget.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/pages/log_table/controller.dart';
import 'package:PiliPlus/utils/extension/widget_ext.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class LogPage<T> extends StatefulWidget {
  const LogPage({super.key});

  @override
  State<LogPage<T>> createState() => _LogPageState<T>();
}

class _LogPageState<T> extends State<LogPage<T>> {
  final _controller = Get.put<LogController<dynamic, T>>(Get.arguments);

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
    return SimpleScaffold(
      appBar: AppBar(title: Text(_controller.title)),
      body: CustomScrollView(
        slivers: [
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          SliverPadding(
            padding: EdgeInsets.only(
              left: 10 + padding.left,
              right: 10 + padding.right,
              bottom: 100 + padding.bottom,
            ),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          ViewSliverSafeArea.horizontal(
            bottom: true,
            minLeft: 10,
            minRight: 10,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            sliver: Obx(() => _buildBody(_controller.loadingState.value)),
          ),
        ],
      ).constraintWidth(constraints: const BoxConstraints(maxWidth: 680)),
    );
  }

  Widget _buildBody(LoadingState<List<T>?> loadingState) {
    return switch (loadingState) {
      Loading() => linearLoading,
      Success(:final response) =>
        response != null && response.isNotEmpty
            ? Builder(
                builder: (context) {
                  final colorScheme = ColorScheme.of(context);
                  final outline = colorScheme.outline.withValues(alpha: 0.1);
                  final divider = Divider(height: 1, color: outline);
                  final sliverDivider = SliverToBoxAdapter(child: divider);
                  final dividerV = VerticalDivider(width: 1, color: outline);
                  return SliverMainAxisGroup(
                    slivers: [
                      sliverDivider,
                      SliverToBoxAdapter(
                        child: ColoredBox(
                          color: colorScheme.onInverseSurface,
                          child: _item(
                            _controller.header,
                            dividerV,
                            isHeader: true,
                          ),
                        ),
                      ),
                      sliverDivider,
                      SliverList.separated(
                        itemCount: response.length,
                        itemBuilder: (context, index) =>
                            _item(response[index], dividerV),
                        separatorBuilder: (context, index) => divider,
                      ),
                      sliverDivider,
                    ],
                  );
                },
              )
            : HttpError(onReload: _controller.onReload),
      Error(:final errMsg) => HttpError(
        errMsg: errMsg,
        onReload: _controller.onReload,
      ),
    };
  }

  Widget _item(T item, Widget divider, {bool isHeader = false}) {
    Widget text(int flex, String text) => Expanded(
      flex: flex,
      child: Padding(
        padding: isHeader
            ? const EdgeInsets.symmetric(vertical: 6)
            : const EdgeInsets.symmetric(vertical: 8),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: isHeader
                ? const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)
                : const TextStyle(fontSize: 13),
          ),
        ),
      ),
    );

    Widget content = Row(
      children: [
        divider,
        for (final (i, j) in _controller.getFlexAndText(item)) ...[
          text(i, j),
          divider,
        ],
      ],
    );
    return IntrinsicHeight(
      child: isHeader ? content : SelectionArea(child: content),
    );
  }
}
