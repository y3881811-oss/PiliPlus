import 'package:PiliPlus/common/widgets/loading_widget/http_error.dart';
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
import 'package:PiliPlus/grpc/bilibili/main/community/reply/v1.pb.dart'
    show FoldCard;
import 'package:PiliPlus/pages/common/reply/fold/reply_fold_mixin.dart';
import 'package:material_ui/material_ui.dart';

mixin ReplyFooterMixin<T extends StatefulWidget, R> on State<T> {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  late EdgeInsets padding;
  ColorScheme get colorScheme;
  BaseReplyFoldMixin<R> get controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    padding = MediaQuery.viewPaddingOf(context);
  }

=======
  ColorScheme get colorScheme;
  BaseReplyFoldMixin<R> get controller;

>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  ColorScheme get colorScheme;
  BaseReplyFoldMixin<R> get controller;

>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  ColorScheme get colorScheme;
  BaseReplyFoldMixin<R> get controller;

>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget buildFooter() {
    final fold = controller.foldCard;
    if (fold != null) return _buildFoldItem(fold);

    controller.onLoadMore();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return buildEndItem();
  }

  Widget _buildFoldItem(FoldCard fold) {
    return Container(
      height: 125,
      alignment: .topCenter,
      margin: .only(bottom: padding.bottom),
      child: Material(
        type: .transparency,
        child: InkWell(
          onTap: controller.loadFoldList,
          child: SizedBox(
            width: .infinity,
            child: Padding(
              padding: const .symmetric(vertical: 12),
              child: Text(
                fold.bottomText,
                textAlign: .center,
                style: TextStyle(fontSize: 12, color: colorScheme.outline),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return _buildFooter(controller.isEnd);
  }

  Widget _buildFoldItem(FoldCard fold) {
    return ViewSafeArea.bottom(
      child: Container(
        height: 125,
        alignment: .topCenter,
        child: Material(
          type: .transparency,
          child: InkWell(
            onTap: controller.loadFoldList,
            child: SizedBox(
              width: .infinity,
              child: Padding(
                padding: const .symmetric(vertical: 12),
                child: Text(
                  fold.bottomText,
                  textAlign: .center,
                  style: TextStyle(fontSize: 12, color: colorScheme.outline),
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
    );
  }

  Widget buildEndItem() {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return Container(
      height: 125,
      alignment: .center,
      margin: .only(bottom: padding.bottom),
      child: Text(
        controller.isEnd ? '没有更多了' : '加载中...',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12, color: colorScheme.outline),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return _buildFooter(true);
  }

  Widget _buildFooter(bool isEnd) {
    return ViewSafeArea.bottom(
      child: SizedBox(
        height: 125,
        child: Center(
          child: Text(
            textAlign: .center,
            isEnd ? '没有更多了' : '加载中...',
            style: TextStyle(fontSize: 12, color: colorScheme.outline),
          ),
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

  Widget emptyWidget() {
    return HttpError(
      errMsg: '还没有评论',
      onReload: controller.onReload,
    );
  }
}
