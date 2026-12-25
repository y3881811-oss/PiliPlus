import 'package:PiliPlus/common/widgets/flutter/refresh_indicator.dart';
import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
import 'package:PiliPlus/common/widgets/loading_widget/loading_widget.dart';
import 'package:PiliPlus/common/widgets/scroll_physics.dart'
    show platformAlwaysClampingPhysics;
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
import 'package:PiliPlus/grpc/bilibili/app/dynamic/v2.pb.dart' show DynamicItem;
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/pages/common/dyn/common_dyn_page.dart';
import 'package:PiliPlus/pages/common/dyn/repost_list/controller.dart';
import 'package:PiliPlus/pages/common/dyn/repost_list/widgets/item.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart' hide ListTile;

class DynRepostPage extends StatelessWidget {
  const DynRepostPage({
    super.key,
    required this.id,
    this.isPortrait = true,
    required this.controller,
  });

  final Object id;
  final bool isPortrait;
  final DynRepostController controller;

  @override
  Widget build(BuildContext context) {
    if (controller.loadingState.value == .loading()) {
      controller.queryData();
    }
    Widget buildBody(LoadingState<List<DynamicItem>?> state) {
      return switch (state) {
        Loading() => const SliverFillRemaining(child: m3eLoading),
        Success(:final response) =>
          response != null && response.isNotEmpty
              ? SliverList.builder(
                  itemCount: response.length,
                  itemBuilder: (context, index) {
                    if (index == response.length - 1) {
                      controller.onLoadMore();
                    }

                    return DynRepostItem(item: response[index]);
                  },
                )
              : HttpError(onReload: controller.onReload),
        Error(:final errMsg) => HttpError(
          errMsg: errMsg,
          onReload: controller.onReload,
        ),
      };
    }

    final child = CustomScrollView(
      primary: true,
      key: const PageStorageKey(DynType.repost),
      physics: isPortrait
          ? platformAlwaysClampingPhysics
          : const AlwaysScrollableScrollPhysics(),
      slivers: [
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        SliverPadding(
          padding: .only(
            bottom: MediaQuery.viewPaddingOf(context).bottom + 100,
          ),
=======
        ViewSliverSafeArea.bottom(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        ViewSliverSafeArea.bottom(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        ViewSliverSafeArea.bottom(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          sliver: Obx(() => buildBody(controller.loadingState.value)),
        ),
      ],
    );
    if (isPortrait) return child;
    return refreshIndicator(onRefresh: controller.onRefresh, child: child);
  }
}
