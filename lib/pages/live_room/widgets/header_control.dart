import 'dart:io' show Platform;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'dart:math' as math;
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/draggable_sheet/dyn.dart';
import 'package:PiliPlus/common/widgets/marquee.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/common/widgets/modal_bottom_sheet_layout.dart';
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/common/widgets/modal_bottom_sheet_layout.dart';
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/common/widgets/modal_bottom_sheet_layout.dart';
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/pages/live_room/controller.dart';
import 'package:PiliPlus/pages/setting/models/play_settings.dart'
    show showPlayerVolumeDialog;
import 'package:PiliPlus/pages/video/widgets/header_control.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/pages/video/widgets/header_layout.dart';
import 'package:PiliPlus/pages/video/widgets/time_battery_mixin.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/pages/video/widgets/header_layout.dart';
import 'package:PiliPlus/pages/video/widgets/time_battery_mixin.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/pages/video/widgets/header_layout.dart';
import 'package:PiliPlus/pages/video/widgets/time_battery_mixin.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/plugin/pl_player/widgets/common_btn.dart';
import 'package:PiliPlus/services/shutdown_timer_service.dart'
    show shutdownTimerService;
import 'package:PiliPlus/utils/android/android_helper.dart';
import 'package:PiliPlus/utils/extension/string_ext.dart';
import 'package:PiliPlus/utils/ios/pip_helper.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:collection/collection.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:material_ui/material_ui.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:media_kit/media_kit.dart' show NativePlayer;

const _kBtnHeight = 30.0;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:media_kit/media_kit.dart' show NativePlayer;

const _kBtnHeight = 30.0;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:media_kit/media_kit.dart' show NativePlayer;

const _kBtnHeight = 30.0;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

class LiveHeaderControl extends StatefulWidget {
  const LiveHeaderControl({
    super.key,
    required this.title,
    required this.upName,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    required this.plPlayerController,
    required this.onSendDanmaku,
    required this.onPlayAudio,
    required this.isPortrait,
    required this.liveController,
    required this.onlineWidget,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required this.isPortrait,
    required this.onPlayAudio,
    required this.onlineWidget,
    required this.onSendDanmaku,
    required this.liveController,
    required this.toolbarAnimCtr,
    required this.plPlayerController,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  });

  final String? title;
  final String? upName;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  final PlPlayerController plPlayerController;
  final VoidCallback onSendDanmaku;
  final VoidCallback onPlayAudio;
  final bool isPortrait;
  final LiveRoomController liveController;
  final Widget onlineWidget;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  final bool isPortrait;
  final Widget onlineWidget;
  final VoidCallback onPlayAudio;
  final VoidCallback onSendDanmaku;
  final LiveRoomController liveController;
  final AnimationController toolbarAnimCtr;
  final PlPlayerController plPlayerController;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  State<LiveHeaderControl> createState() => _LiveHeaderControlState();
}

class _LiveHeaderControlState extends State<LiveHeaderControl>
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    with TimeBatteryMixin {
=======
    with TimeBatteryMixin, ToolbarAnimMixin {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    with TimeBatteryMixin, ToolbarAnimMixin {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    with TimeBatteryMixin, ToolbarAnimMixin {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  @override
  late final plPlayerController = widget.plPlayerController;

  @override
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  bool get horizontalScreen => true;
=======
  bool get horizontalScreen => plPlayerController.horizontalScreen;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  bool get horizontalScreen => plPlayerController.horizontalScreen;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  bool get horizontalScreen => plPlayerController.horizontalScreen;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  bool get isFullScreen => plPlayerController.isFullScreen.value;

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  @override
  bool get isPortrait => widget.isPortrait;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late bool _isPortrait;
  @override
  bool get isPortrait => horizontalScreen ? widget.isPortrait : _isPortrait;

  late final liveController = widget.liveController;
  @override
  late final AnimationController toolbarAnimCtr = widget.toolbarAnimCtr;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!horizontalScreen) {
      _isPortrait = MediaQuery.isPortraitOf(context);
    }
  }

  Widget _titleBuilder() {
    return MarqueeText(
      liveController.title.value,
      spacing: 30,
      velocity: 30,
      strutStyle: const StrutStyle(fontSize: 15, leading: 0),
      style: const TextStyle(fontSize: 15, height: 1, color: Colors.white),
    );
  }

  Widget _backBtn() {
    return ComBtn(
      height: _kBtnHeight,
      tooltip: '返回',
      icon: const Icon(FontAwesomeIcons.arrowLeft, size: 15),
      onTap: () {
        if (plPlayerController.isDesktopPip) {
          plPlayerController.exitDesktopPip();
        } else {
          plPlayerController.triggerFullScreen(status: false);
        }
      },
    );
  }

  Widget _buildSubtitle() {
    return Row(
      spacing: 10,
      mainAxisSize: .min,
      children: [
        if (widget.upName case final upName?)
          Text(
            upName,
            style: const TextStyle(fontSize: 12, color: Colors.white),
          ),
        liveController.watchedWidget,
        widget.onlineWidget,
        liveController.timeWidget,
      ],
    );
  }

  Widget _alwaysOnTopBuilder() {
    final isAlwaysOnTop = plPlayerController.isAlwaysOnTop.value;
    return ComBtn(
      height: _kBtnHeight,
      tooltip: '${isAlwaysOnTop ? '取消' : ''}置顶',
      icon: isAlwaysOnTop
          ? const Icon(
              size: 18,
              Icons.push_pin,
              color: Colors.white,
            )
          : const Icon(
              size: 18,
              Icons.push_pin_outlined,
              color: Colors.white,
            ),
      onTap: () => plPlayerController.setAlwaysOnTop(!isAlwaysOnTop),
    );
  }

  Widget _dmBtn() {
    return ComBtn(
      height: _kBtnHeight,
      tooltip: '发弹幕',
      icon: const Icon(
        size: 18,
        Icons.comment_outlined,
        color: Colors.white,
      ),
      onTap: widget.onSendDanmaku,
    );
  }

  Widget _pipBtn() {
    return ComBtn(
      height: _kBtnHeight,
      tooltip: '画中画',
      onTap: () {
        if (PlatformUtils.isDesktop) {
          plPlayerController.toggleDesktopPip();
        } else {
          plPlayerController.enterPip();
        }
      },
      icon: const Icon(
        size: 18,
        Icons.picture_in_picture_outlined,
        color: Colors.white,
      ),
    );
  }

  Widget _playAudioBuilder() {
    return ComBtn(
      height: _kBtnHeight,
      tooltip: '仅播放音频',
      onTap: () {
        plPlayerController.onlyPlayAudio.toggle();
        widget.onPlayAudio();
      },
      icon: plPlayerController.onlyPlayAudio.value
          ? const Icon(
              size: 18,
              MdiIcons.musicCircle,
              color: Colors.white,
            )
          : const Icon(
              size: 18,
              MdiIcons.musicCircleOutline,
              color: Colors.white,
            ),
    );
  }

  Widget _backgroundPlayBuilder() {
    final continuePlayInBackground =
        plPlayerController.continuePlayInBackground.value;
    return ComBtn(
      height: _kBtnHeight,
      tooltip: '${continuePlayInBackground ? '关闭' : ''}后台播放',
      onTap: plPlayerController.setContinuePlayInBackground,
      icon: continuePlayInBackground
          ? const Icon(
              size: 18,
              Icons.play_circle,
              color: Colors.white,
            )
          : const Icon(
              size: 18,
              Icons.play_circle_outline,
              color: Colors.white,
            ),
    );
  }

  Widget _scheduleBtn() {
    return ComBtn(
      height: _kBtnHeight,
      tooltip: '定时关闭',
      onTap: () => shutdownTimerService.showScheduleExitDialog(
        context,
        isLive: true,
      ),
      icon: const Icon(
        size: 18,
        Icons.schedule,
        color: Colors.white,
      ),
    );
  }

  Widget _moreBtn(bool isFSOrPip, NativePlayer player) {
    return SizedBox.square(
      dimension: 30,
      child: PopupMenuButton(
        iconSize: 18,
        padding: .zero,
        iconColor: Colors.white,
        itemBuilder: (context) => [
          PopupMenuItem(
            height: 35,
            onTap: _showLiveStreamDialog,
            child: const Row(
              spacing: 8,
              children: [
                Icon(Icons.alt_route, size: 17),
                Text('切换路线', style: TextStyle(fontSize: 14)),
              ],
            ),
          ),
          PopupMenuItem(
            height: 35,
            child: const Row(
              spacing: 8,
              children: [
                Icon(Icons.info_outline, size: 17),
                Text('播放信息', style: TextStyle(fontSize: 14)),
              ],
            ),
            onTap: () =>
                HeaderControlState.showPlayerInfo(context, player: player),
          ),
          if (PlatformUtils.isMobile)
            PopupMenuItem(
              height: 35,
              child: Row(
                spacing: 8,
                children: [
                  const Icon(Icons.volume_up, size: 17),
                  Text(
                    '播放器音量: ${player.getProperty('volume').subLength(3)}%',
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
              onTap: () => showPlayerVolumeDialog(
                context,
                () {},
                onChanged: player.setVolume,
              ),
            ),
        ],
      ),
    );
  }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  Widget build(BuildContext context) {
    final isFullScreen = this.isFullScreen;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    showCurrTimeIfNeeded(isFullScreen);
    final liveController = widget.liveController;
    Widget child;
    child = Obx(
      key: titleKey,
      () => MarqueeText(
        liveController.title.value,
        spacing: 30,
        velocity: 30,
        strutStyle: const StrutStyle(fontSize: 15, leading: 0),
        style: const TextStyle(fontSize: 15, height: 1, color: Colors.white),
      ),
    );
    if (isFullScreen) {
      child = Column(
        spacing: 5,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          child,
          Row(
            spacing: 10,
            children: [
              if (widget.upName case final upName?)
                Text(
                  upName,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              liveController.watchedWidget,
              widget.onlineWidget,
              liveController.timeWidget,
            ],
          ),
        ],
      );
    }
    child = Expanded(child: child);

    const btnHeight = 30.0;

    return Padding(
      padding: const .symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          if (isFullScreen || plPlayerController.isDesktopPip)
            ComBtn(
              height: btnHeight,
              tooltip: '返回',
              icon: const Icon(FontAwesomeIcons.arrowLeft, size: 15),
              onTap: () {
                if (plPlayerController.isDesktopPip) {
                  plPlayerController.exitDesktopPip();
                } else {
                  plPlayerController.triggerFullScreen(status: false);
                }
              },
            ),
          child,
          ...?timeBatteryWidgets,
          const SizedBox(width: 10),
          if (PlatformUtils.isDesktop && !plPlayerController.isDesktopPip)
            Obx(() {
              final isAlwaysOnTop = plPlayerController.isAlwaysOnTop.value;
              return ComBtn(
                height: btnHeight,
                tooltip: '${isAlwaysOnTop ? '取消' : ''}置顶',
                icon: isAlwaysOnTop
                    ? const Icon(
                        size: 18,
                        Icons.push_pin,
                        color: Colors.white,
                      )
                    : const Icon(
                        size: 18,
                        Icons.push_pin_outlined,
                        color: Colors.white,
                      ),
                onTap: () => plPlayerController.setAlwaysOnTop(!isAlwaysOnTop),
              );
            }),
          if (isFullScreen || PlatformUtils.isDesktop)
            ComBtn(
              height: btnHeight,
              tooltip: '发弹幕',
              icon: const Icon(
                size: 18,
                Icons.comment_outlined,
                color: Colors.white,
              ),
              onTap: widget.onSendDanmaku,
            ),
          if ((Platform.isAndroid && PiliAndroidHelper.isPipAvailable) ||
              (Platform.isIOS && IOSPipHelper.isAvailable) ||
              (PlatformUtils.isDesktop && !isFullScreen))
            ComBtn(
              height: btnHeight,
              tooltip: '画中画',
              onTap: () {
                if (PlatformUtils.isDesktop) {
                  plPlayerController.toggleDesktopPip();
                } else {
                  plPlayerController.enterPip();
                }
              },
              icon: const Icon(
                size: 18,
                Icons.picture_in_picture_outlined,
                color: Colors.white,
              ),
            ),
          Obx(
            () => ComBtn(
              height: btnHeight,
              tooltip: '仅播放音频',
              onTap: () {
                plPlayerController.onlyPlayAudio.toggle();
                widget.onPlayAudio();
              },
              icon: plPlayerController.onlyPlayAudio.value
                  ? const Icon(
                      size: 18,
                      MdiIcons.musicCircle,
                      color: Colors.white,
                    )
                  : const Icon(
                      size: 18,
                      MdiIcons.musicCircleOutline,
                      color: Colors.white,
                    ),
            ),
          ),
          if (PlatformUtils.isMobile)
            Obx(() {
              final continuePlayInBackground =
                  plPlayerController.continuePlayInBackground.value;
              return ComBtn(
                height: btnHeight,
                tooltip: '${continuePlayInBackground ? '关闭' : ''}后台播放',
                onTap: plPlayerController.setContinuePlayInBackground,
                icon: continuePlayInBackground
                    ? const Icon(
                        size: 18,
                        Icons.play_circle,
                        color: Colors.white,
                      )
                    : const Icon(
                        size: 18,
                        Icons.play_circle_outline,
                        color: Colors.white,
                      ),
              );
            }),
          ComBtn(
            height: btnHeight,
            tooltip: '定时关闭',
            onTap: () => shutdownTimerService.showScheduleExitDialog(
              context,
              isFullScreen: isFullScreen,
              isLive: true,
            ),
            icon: const Icon(
              size: 18,
              Icons.schedule,
              color: Colors.white,
            ),
          ),
          if (plPlayerController.videoPlayerController case final player?)
            SizedBox.square(
              dimension: 30,
              child: PopupMenuButton(
                iconSize: 18,
                padding: .zero,
                iconColor: Colors.white,
                itemBuilder: (context) => [
                  PopupMenuItem(
                    height: 35,
                    onTap: _showLiveStreamDialog,
                    child: const Row(
                      spacing: 8,
                      children: [
                        Icon(Icons.alt_route, size: 17),
                        Text('切换路线', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    height: 35,
                    child: const Row(
                      spacing: 8,
                      children: [
                        Icon(Icons.info_outline, size: 17),
                        Text('播放信息', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    onTap: () => HeaderControlState.showPlayerInfo(
                      context,
                      player: player,
                    ),
                  ),
                  if (PlatformUtils.isMobile)
                    PopupMenuItem(
                      height: 35,
                      child: Row(
                        spacing: 8,
                        children: [
                          const Icon(Icons.volume_up, size: 17),
                          Text(
                            '播放器音量: ${player.getProperty('volume').subLength(3)}%',
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                      onTap: () => showPlayerVolumeDialog(
                        context,
                        () {},
                        onChanged: player.setVolume,
                      ),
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
    final isFSOrPip = isFullScreen || plPlayerController.isDesktopPip;

    showCurrTimeIfNeeded(isFullScreen);

    return Padding(
      padding: const .symmetric(horizontal: 14, vertical: 13),
      child: HeaderLayout(
        leading: isFSOrPip ? _backBtn() : null,
        title: Obx(_titleBuilder),
        subtitle: isFullScreen ? _buildSubtitle() : null,
        actions: Row(
          mainAxisSize: .min,
          children: [
            ...timeBatteryWidgets,
            const SizedBox(width: 10),
            if (PlatformUtils.isDesktop) Obx(_alwaysOnTopBuilder),
            if (isFullScreen || PlatformUtils.isDesktop) _dmBtn(),
            if ((Platform.isAndroid && PiliAndroidHelper.isPipAvailable) ||
                (Platform.isIOS && IOSPipHelper.isAvailable) ||
                (PlatformUtils.isDesktop &&
                    (plPlayerController.isDesktopPip || !isFullScreen)))
              _pipBtn(),
            Obx(_playAudioBuilder),
            if (PlatformUtils.isMobile) Obx(_backgroundPlayBuilder),
            _scheduleBtn(),
            if (plPlayerController.videoPlayerController case final player?)
              _moreBtn(isFSOrPip, player),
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
    );
  }

  void _showLiveStreamDialog() {
    final controller = widget.liveController;
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      constraints: BoxConstraints(
        maxWidth: math.min(640, MediaQuery.shortestSideOf(context)),
      ),
=======
      constraints: const BoxConstraints(),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      constraints: const BoxConstraints(),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      constraints: const BoxConstraints(),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      builder: (context) {
        final maxChildSize =
            PlatformUtils.isMobile && !MediaQuery.isPortraitOf(context)
            ? 1.0
            : 0.7;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        return DynDraggableScrollableSheet(
=======
        final child = DynDraggableScrollableSheet(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        final child = DynDraggableScrollableSheet(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        final child = DynDraggableScrollableSheet(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          minChildSize: 0,
          maxChildSize: maxChildSize,
          snap: true,
          expand: false,
          snapSizes: [maxChildSize],
          initialChildSize: maxChildSize,
          builder: (context, scrollController) {
            final colorScheme = ColorScheme.of(context);
            final secondary = colorScheme.secondary;
            final onSurfaceVariant = colorScheme.onSurfaceVariant;
            final currStyle = TextStyle(fontSize: 14, color: secondary);
            return Column(
              children: [
                InkWell(
                  onTap: Get.back,
                  borderRadius: Style.bottomSheetRadius,
                  child: SizedBox(
                    height: 35,
                    child: Center(
                      child: Container(
                        width: 32,
                        height: 3,
                        decoration: BoxDecoration(
                          color: colorScheme.outline,
                          borderRadius: const .all(.circular(1.5)),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  child: ListView(
                    controller: scrollController,
                    padding: .only(
                      bottom: MediaQuery.viewPaddingOf(context).bottom + 100,
                    ),
                    children: controller.stream.mapIndexed((si, stream) {
                      final isCurrStream = si == controller.streamIndex;
                      final streamColor = isCurrStream
                          ? secondary
                          : onSurfaceVariant;
                      return _ExpansionTile(
                        initiallyExpanded: isCurrStream,
                        iconColor: streamColor,
                        collapsedIconColor: streamColor,
                        title: Text(
                          stream.protocolName ?? si.toString(),
                          style: isCurrStream
                              ? currStyle
                              : const TextStyle(fontSize: 14),
                        ),
                        children: stream.format.mapIndexed((fi, format) {
                          final isCurrFormat =
                              isCurrStream && fi == controller.formatIndex;
                          final formatColor = isCurrFormat
                              ? secondary
                              : onSurfaceVariant;
                          return _ExpansionTile(
                            initiallyExpanded: isCurrFormat,
                            iconColor: formatColor,
                            collapsedIconColor: formatColor,
                            title: Text(
                              format.formatName ?? fi.toString(),
                              style: isCurrFormat
                                  ? currStyle
                                  : const TextStyle(fontSize: 14),
                            ),
                            children: format.codec.mapIndexed((ci, codec) {
                              final isCurrCodec =
                                  isCurrFormat && ci == controller.codecIndex;
                              final codecColor = isCurrCodec
                                  ? secondary
                                  : onSurfaceVariant;
                              return _ExpansionTile(
                                initiallyExpanded: isCurrCodec,
                                iconColor: codecColor,
                                collapsedIconColor: codecColor,
                                title: Text(
                                  '${codec.codecName ?? ci.toString()} (${codec.currentQn.desc})',
                                  style: isCurrCodec
                                      ? currStyle
                                      : const TextStyle(fontSize: 14),
                                ),
                                children: codec.urlInfo.mapIndexed((ui, url) {
                                  final isCurrUrl =
                                      isCurrCodec &&
                                      ui == controller.liveUrlIndex;
                                  return ListTile(
                                    dense: true,
                                    title: Text(
                                      '${url.host}...',
                                      style: isCurrUrl
                                          ? const TextStyle(fontSize: 14)
                                          : TextStyle(
                                              fontSize: 14,
                                              color: onSurfaceVariant,
                                            ),
                                    ),
                                    selected: isCurrUrl,
                                    onTap: isCurrUrl
                                        ? null
                                        : () {
                                            Get.back();
                                            controller.initLiveUrl(
                                              streamIndex: si,
                                              formatIndex: fi,
                                              codecIndex: ci,
                                              liveUrlIndex: ui,
                                            );
                                            GStorage.setting.put(
                                              SettingBoxKey.liveStream,
                                              [
                                                stream.protocolName!,
                                                format.formatName!,
                                                codec.codecName!,
                                              ],
                                            );
                                          },
                                  );
                                }).toList(),
                              );
                            }).toList(),
                          );
                        }).toList(),
                      );
                    }).toList(),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  child: CustomScrollView(
                    controller: scrollController,
                    slivers: [
                      ViewSliverSafeArea.bottom(
                        sliver: SliverList.list(
                          children: controller.stream.mapIndexed((si, stream) {
                            final isCurrStream = si == controller.streamIndex;
                            final streamColor = isCurrStream
                                ? secondary
                                : onSurfaceVariant;
                            return _ExpansionTile(
                              initiallyExpanded: isCurrStream,
                              iconColor: streamColor,
                              collapsedIconColor: streamColor,
                              title: Text(
                                stream.protocolName ?? si.toString(),
                                style: isCurrStream
                                    ? currStyle
                                    : const TextStyle(fontSize: 14),
                              ),
                              children: stream.format.mapIndexed((fi, format) {
                                final isCurrFormat =
                                    isCurrStream &&
                                    fi == controller.formatIndex;
                                final formatColor = isCurrFormat
                                    ? secondary
                                    : onSurfaceVariant;
                                return _ExpansionTile(
                                  initiallyExpanded: isCurrFormat,
                                  iconColor: formatColor,
                                  collapsedIconColor: formatColor,
                                  title: Text(
                                    format.formatName ?? fi.toString(),
                                    style: isCurrFormat
                                        ? currStyle
                                        : const TextStyle(fontSize: 14),
                                  ),
                                  children: format.codec.mapIndexed((
                                    ci,
                                    codec,
                                  ) {
                                    final isCurrCodec =
                                        isCurrFormat &&
                                        ci == controller.codecIndex;
                                    final codecColor = isCurrCodec
                                        ? secondary
                                        : onSurfaceVariant;
                                    return _ExpansionTile(
                                      initiallyExpanded: isCurrCodec,
                                      iconColor: codecColor,
                                      collapsedIconColor: codecColor,
                                      title: Text(
                                        '${codec.codecName ?? ci.toString()} (${codec.currentQn.desc})',
                                        style: isCurrCodec
                                            ? currStyle
                                            : const TextStyle(fontSize: 14),
                                      ),
                                      children: codec.urlInfo.mapIndexed((
                                        ui,
                                        url,
                                      ) {
                                        final isCurrUrl =
                                            isCurrCodec &&
                                            ui == controller.liveUrlIndex;
                                        return ListTile(
                                          dense: true,
                                          title: Text(
                                            '${url.host}...',
                                            style: isCurrUrl
                                                ? const TextStyle(fontSize: 14)
                                                : TextStyle(
                                                    fontSize: 14,
                                                    color: onSurfaceVariant,
                                                  ),
                                          ),
                                          selected: isCurrUrl,
                                          onTap: isCurrUrl
                                              ? null
                                              : () {
                                                  Get.back();
                                                  controller.initLiveUrl(
                                                    streamIndex: si,
                                                    formatIndex: fi,
                                                    codecIndex: ci,
                                                    liveUrlIndex: ui,
                                                  );
                                                  GStorage.setting.put(
                                                    SettingBoxKey.liveStream,
                                                    [
                                                      stream.protocolName!,
                                                      format.formatName!,
                                                      codec.codecName!,
                                                    ],
                                                  );
                                                },
                                        );
                                      }).toList(),
                                    );
                                  }).toList(),
                                );
                              }).toList(),
                            );
                          }).toList(),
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
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
        return ModalBottomSheetLayout.width(child: child);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        return ModalBottomSheetLayout.width(child: child);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        return ModalBottomSheetLayout.width(child: child);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      },
    );
  }
}

class _ExpansionTile extends ExpansionTile {
  const _ExpansionTile({
    required super.title,
    super.initiallyExpanded,
    super.iconColor,
    super.collapsedIconColor,
    super.children,
  }) : super(
         dense: true,
         childrenPadding: const .only(left: 20),
       );
}
