import 'dart:async' show Timer;

import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/selection_text.dart';
import 'package:PiliPlus/models_new/live/live_superchat/item.dart';
import 'package:PiliPlus/pages/member/widget/medal_widget.dart';
import 'package:PiliPlus/utils/app_scheme.dart';
import 'package:PiliPlus/utils/color_utils.dart';
import 'package:PiliPlus/utils/date_utils.dart';
import 'package:PiliPlus/utils/extension/iterable_ext.dart';
import 'package:PiliPlus/utils/extension/selectable_region_ext.dart';
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/screenshot.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

part 'package:PiliPlus/common/widgets/context_menu/live_menu_helper.dart';

class SuperChatCard extends StatefulWidget {
  const SuperChatCard({
    super.key,
    required this.item,
    this.onRemove,
    this.persistentSC = false,
    this.onReport,
  });

  final SuperChatItem item;
  final VoidCallback? onRemove;
  final bool persistentSC;
  final VoidCallback? onReport;

  @override
  State<SuperChatCard> createState() => _SuperChatCardState();
}

class _SuperChatCardState extends State<SuperChatCard> {
  Timer? _timer;
  RxInt? _remains;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
  late SuperChatItem item;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  late SuperChatItem item;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  late SuperChatItem item;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    if (!widget.persistentSC) {
      if (widget.item.expired) {
        _remove();
        return;
      }
      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final offset = widget.item.endTime - now;
      if (offset > 0) {
        _remains = offset.obs;
        _startTimer();
      } else {
        _remove();
      }
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    _init();
  }

  @override
  void didUpdateWidget(SuperChatCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.item != oldWidget.item) {
      _init();
    }
  }

  void _init() {
    item = widget.item;
    if (widget.persistentSC) return;
    _cancelTimer();
    if (item.expired) {
      _remove();
      return;
    }
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final offset = item.endTime - now;
    if (offset > 0) {
      _remains = offset.obs;
      _startTimer();
    } else {
      _remove();
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    }
  }

  void _remove() {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Timer(const Duration(seconds: 1), _onRemove);
    });
  }

  void _onRemove() {
    widget
      ..item.expired = true
      ..onRemove?.call();
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => Timer(const Duration(seconds: 1), _onRemove),
    );
  }

  void _onRemove() {
    item.expired = true;
    widget.onRemove?.call();
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  void _callback(_) {
    final remains = _remains!.value;
    if (remains > 0) {
      _remains!.value = remains - 1;
    } else {
      _cancelTimer();
      _onRemove();
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), _callback);
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _cancelTimer();
    super.dispose();
  }

  void _showMenu(Offset offset, SuperChatItem item) {
    final flag = _timer != null;
    if (flag) {
      _cancelTimer();
    }
    showMenu(
      context: context,
      position: PageUtils.menuPosition(offset),
      items: [
        PopupMenuItem(
          height: 38,
          onTap: () => Get.toNamed('/member?mid=${item.uid}'),
          child: Text(
            '访问: ${item.userInfo.uname}',
            style: const TextStyle(fontSize: 13),
          ),
        ),
        PopupMenuItem(
          height: 38,
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          onTap: () => Utils.copyText(item.message),
          child: const Text(
            '复制 SC 文本',
            style: TextStyle(fontSize: 13),
          ),
        ),
        PopupMenuItem(
          height: 38,
<<<<<<< HEAD
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          onTap: () => Utils.copyText(Utils.jsonEncoder.convert(item.toJson())),
          child: const Text(
            '复制 SC 信息',
            style: TextStyle(fontSize: 13),
          ),
        ),
        PopupMenuItem(
          height: 38,
          onTap: () {
            if (!mounted) return;
            _screenShot(context, item);
          },
          child: const Text(
            '保存为图片',
            style: TextStyle(fontSize: 13),
          ),
        ),
        PopupMenuItem(
          height: 38,
          onTap: widget.onReport,
          child: const Text(
            '举报',
            style: TextStyle(fontSize: 13),
          ),
        ),
      ],
    ).whenComplete(() {
      if (flag && mounted) {
        _startTimer();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return _build(item: widget.item, remains: _remains, showMenu: _showMenu);
=======
    return _build(item: item, remains: _remains, showMenu: _showMenu);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    return _build(item: item, remains: _remains, showMenu: _showMenu);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    return _build(item: item, remains: _remains, showMenu: _showMenu);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }
}

Widget _build({
  required SuperChatItem item,
  Function(Offset, SuperChatItem)? showMenu,
  RxInt? remains,
}) {
  final bottomColor = ColourUtils.parseColor(item.backgroundBottomColor);
  final border = BorderSide(color: bottomColor);

  Widget name = Text(
    item.userInfo.uname,
    maxLines: 1,
    overflow: .ellipsis,
    style: TextStyle(
      color: ColourUtils.parseColor(item.userInfo.nameColor),
    ),
  );
  if (item.medalInfo case final medal?) {
    try {
      name = Row(
        spacing: 5,
        children: [
          MedalWidget.fromMedalInfo(
            medal: medal,
            padding: MedalWidget.mediumPadding,
          ),
          Flexible(child: name),
        ],
      );
    } catch (e, s) {
      if (kDebugMode) {
        Utils.reportError(e, s);
      }
    }
  }

  Widget price = Text("￥${item.price}", style: TextStyle(color: bottomColor));
  Widget? remains_;
  if (remains != null) {
    remains_ = Obx(
      () => Text(
        remains.toString(),
        style: const TextStyle(fontSize: 14, color: Colors.grey),
      ),
    );
  } else {
    price = Row(
      crossAxisAlignment: .end,
      mainAxisAlignment: .spaceBetween,
      children: [
        price,
        Text(
          DateFormatUtils.format(
            item.startSime,
            format: DateFormatUtils.longFormatDs,
          ),
          style: TextStyle(color: bottomColor, fontSize: 13.5),
        ),
      ],
    );
  }

  Widget top = Container(
    decoration: BoxDecoration(
      borderRadius: const .vertical(top: .circular(8)),
      color: ColourUtils.parseColor(item.backgroundColor),
      border: Border(top: border, left: border, right: border),
      image: item.backgroundImage == null
          ? null
          : DecorationImage(
              alignment: .topRight,
              image: CachedNetworkImageProvider(
                ImageUtils.safeThumbnailUrl(item.backgroundImage),
              ),
            ),
    ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    padding: const EdgeInsets.all(8),
=======
    height: _kTopHeight,
    padding: const EdgeInsets.all(_kTopPadding),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    height: _kTopHeight,
    padding: const EdgeInsets.all(_kTopPadding),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    height: _kTopHeight,
    padding: const EdgeInsets.all(_kTopPadding),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    child: Row(
      spacing: 12,
      children: [
        _avatar(item.userInfo.face, item.userInfo.faceFrame),
        Expanded(
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [name, price],
          ),
        ),
        ?remains_,
      ],
    ),
  );

  final Widget msg;

  final style = TextStyle(
    color: ColourUtils.parseColor(item.messageFontColor),
    // decoration: widget.persistentSC && item.deleted
    //     ? .lineThrough
    //     : null,
    // decorationThickness: 1.5,
    // decorationStyle: .double,
    // decorationColor: Colors.white,
  );

  if (showMenu != null) {
    void showMenu_(TapUpDetails e) => showMenu(e.globalPosition, item);
    top = GestureDetector(
      onTapUp: showMenu_,
      onSecondaryTapUp: PlatformUtils.isDesktop ? showMenu_ : null,
      child: top,
    );
    msg = TextSelectionTheme(
      data: TextSelectionThemeData(
        selectionColor: Color.lerp(bottomColor, Colors.black, .26),
        selectionHandleColor: Color.lerp(
          bottomColor,
          Colors.white,
          .26,
        ),
      ),
      child: SelectionText(
        item.message,
        contextMenuBuilder: scMenuBuilder,
        style: style,
      ),
    );
  } else {
    msg = Text(item.message, style: style);
  }

  return Column(
    mainAxisSize: .min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      top,
      Container(
        decoration: BoxDecoration(
          borderRadius: const .vertical(bottom: .circular(8)),
          color: bottomColor,
        ),
        padding: const .all(8),
        child: msg,
      ),
    ],
  );
}

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
Widget _avatar(String face, String? faceFrame) {
  const size = 45.0;
  final avatar = NetworkImgLayer(
    src: face,
    width: size,
    height: size,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
const _kAvatarSize = 45.0;
const _kTopPadding = 8.0;
const _kTopHeight = _kAvatarSize + 2 * _kTopPadding;

Widget _avatar(String face, String? faceFrame) {
  final avatar = NetworkImgLayer(
    src: face,
    width: _kAvatarSize,
    height: _kAvatarSize,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    type: .avatar,
  );
  if (faceFrame != null && faceFrame.isNotEmpty) {
    const ratio = 1.16;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    const pendantSize = size * ratio;
    const offset = ((1 - ratio) * size) / 2;
=======
    const pendantSize = _kAvatarSize * ratio;
    const offset = ((1 - ratio) * _kAvatarSize) / 2;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    const pendantSize = _kAvatarSize * ratio;
    const offset = ((1 - ratio) * _kAvatarSize) / 2;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    const pendantSize = _kAvatarSize * ratio;
    const offset = ((1 - ratio) * _kAvatarSize) / 2;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return Stack(
      clipBehavior: .none,
      alignment: .center,
      children: [
        avatar,
        Positioned(
          top: offset,
          child: NetworkImgLayer(
            type: .emote,
            width: pendantSize,
            height: pendantSize,
            src: faceFrame,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            getPlaceHolder: () => const SizedBox.shrink(),
=======
            placeHolder: () => null,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            placeHolder: () => null,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            placeHolder: () => null,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          ),
        ),
      ],
    );
  }
  return avatar;
}

Future<void> _screenShot(BuildContext context, SuperChatItem item) async {
  final image = await Screenshot.screenshot(
    context,
    Material(
      type: .transparency,
      child: _build(item: item),
    ),
    constraints: const BoxConstraints(maxWidth: 400),
    pixelRatio: 3,
    future: Future.pause, // wait for asset async loaded
  );
  final bytes = await image.toByteData(format: .png);
  image.dispose();
  final picName =
      'Bili_SuperChat_${item.roomid}_${item.userInfo.uname}_￥${item.price}_${item.id}';
  ImageUtils.saveByteImg(
    bytes: bytes!.buffer.asUint8List(),
    fileName: picName,
  );
}
