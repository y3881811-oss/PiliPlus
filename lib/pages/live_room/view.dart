<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'dart:io';
import 'dart:math';
import 'dart:ui';

import 'package:PiliPlus/common/assets.dart';
import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/button/icon_button.dart';
import 'package:PiliPlus/common/widgets/custom_icon.dart';
import 'package:PiliPlus/common/widgets/extra_hittest_stack.dart';
import 'package:PiliPlus/common/widgets/flutter/pop_scope.dart';
import 'package:PiliPlus/common/widgets/gesture/horizontal_drag_gesture_recognizer.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/keep_alive_wrapper.dart';
import 'package:PiliPlus/common/widgets/route_aware_mixin.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
import 'package:PiliPlus/common/widgets/scroll_physics.dart'
    show tabBarScrollPhysics;
import 'package:PiliPlus/models/common/live/live_contribution_rank_type.dart';
import 'package:PiliPlus/models_new/live/live_room_info_h5/data.dart';
import 'package:PiliPlus/models_new/live/live_superchat/item.dart';
import 'package:PiliPlus/pages/common/publish/publish_route.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'dart:io' show Platform;

import 'package:PiliPlus/common/assets.dart';
import 'package:PiliPlus/common/widgets/button/icon_button.dart';
import 'package:PiliPlus/common/widgets/extra_hittest_stack.dart';
import 'package:PiliPlus/common/widgets/flutter/pop_scope.dart';
import 'package:PiliPlus/common/widgets/gesture/horizontal_drag_gesture_recognizer.dart';
import 'package:PiliPlus/common/widgets/icon/custom_icons.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/modal_bottom_sheet_layout.dart';
import 'package:PiliPlus/common/widgets/route_aware_mixin.dart';
import 'package:PiliPlus/common/widgets/scroll_physics.dart'
    show tabBarScrollPhysics;
import 'package:PiliPlus/common/widgets/simple_colored_box.dart';
import 'package:PiliPlus/models/common/live/live_contribution_rank_type.dart';
import 'package:PiliPlus/models_new/live/live_room_info_h5/data.dart';
import 'package:PiliPlus/models_new/live/live_superchat/item.dart';
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/pages/danmaku/danmaku_model.dart';
import 'package:PiliPlus/pages/fans_medal/controller.dart';
import 'package:PiliPlus/pages/fans_medal/medal_setting_mixin.dart';
import 'package:PiliPlus/pages/live_emote/controller.dart';
import 'package:PiliPlus/pages/live_room/contribution_rank/controller.dart';
import 'package:PiliPlus/pages/live_room/contribution_rank/view.dart';
import 'package:PiliPlus/pages/live_room/controller.dart';
import 'package:PiliPlus/pages/live_room/medal/medal_mixin.dart';
import 'package:PiliPlus/pages/live_room/superchat/superchat_card.dart';
import 'package:PiliPlus/pages/live_room/superchat/superchat_panel.dart';
import 'package:PiliPlus/pages/live_room/widgets/bottom_control.dart';
import 'package:PiliPlus/pages/live_room/widgets/chat_panel.dart';
import 'package:PiliPlus/pages/live_room/widgets/header_control.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/pages/video/widgets/player_focus.dart';
import 'package:PiliPlus/pages/webview/view.dart';
=======
import 'package:PiliPlus/pages/live_room/widgets/live_player_layout.dart';
import 'package:PiliPlus/pages/live_room/widgets/live_room_layout.dart';
import 'package:PiliPlus/pages/video/widgets/player_focus.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/pages/live_room/widgets/live_player_layout.dart';
import 'package:PiliPlus/pages/live_room/widgets/live_room_layout.dart';
import 'package:PiliPlus/pages/video/widgets/player_focus.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/pages/live_room/widgets/live_player_layout.dart';
import 'package:PiliPlus/pages/live_room/widgets/live_room_layout.dart';
import 'package:PiliPlus/pages/video/widgets/player_focus.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/plugin/pl_player/controller.dart';
import 'package:PiliPlus/plugin/pl_player/models/play_status.dart';
import 'package:PiliPlus/plugin/pl_player/utils/danmaku_options.dart';
import 'package:PiliPlus/plugin/pl_player/utils/fullscreen.dart';
import 'package:PiliPlus/plugin/pl_player/view/view.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/services/service_locator.dart';
import 'package:PiliPlus/utils/android/bindings.g.dart';
import 'package:PiliPlus/utils/extension/num_ext.dart';
import 'package:PiliPlus/utils/extension/size_ext.dart';
import 'package:PiliPlus/utils/extension/theme_ext.dart';
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:PiliPlus/utils/max_screen_size.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/services/service_locator.dart'
    show videoPlayerServiceHandler;
import 'package:PiliPlus/utils/android/bindings.g.dart';
import 'package:PiliPlus/utils/colors.dart';
import 'package:PiliPlus/utils/extension/theme_ext.dart';
import 'package:PiliPlus/utils/global_data.dart';
import 'package:PiliPlus/utils/image_utils.dart';
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/mobile_observer.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/share_utils.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:PiliPlus/utils/theme_utils.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:cached_network_image_ce/cached_network_image.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:canvas_danmaku/danmaku_screen.dart';
=======
import 'package:canvas_danmaku/canvas_danmaku.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:canvas_danmaku/canvas_danmaku.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:canvas_danmaku/canvas_danmaku.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:screen_brightness_platform_interface/screen_brightness_platform_interface.dart';

=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:piliplus_share/resize_image/image.dart';
import 'package:screen_brightness_platform_interface/screen_brightness_platform_interface.dart';

const _kBtnSize = 34.0;
const _kBtnIconSize = 22.0;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
const baseWhite = Color(0xFFEEEEEE);

class LiveRoomPage extends StatefulWidget {
  const LiveRoomPage({super.key});

  @override
  State<LiveRoomPage> createState() => _LiveRoomPageState();
}

class _LiveRoomPageState extends State<LiveRoomPage>
    with
        WidgetsBindingObserver,
        RouteAware,
        RouteAwareMixin,
        MedalSettingMixin,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        LiveMedalMixin {
=======
        LiveMedalMixin,
        SingleTickerProviderStateMixin {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        LiveMedalMixin,
        SingleTickerProviderStateMixin {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        LiveMedalMixin,
        SingleTickerProviderStateMixin {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late final fullScreenSCWidth = Pref.fullScreenSCWidth;
  PlayOwner get _playOwner => (tag: heroTag, type: null);
  final String heroTag = Utils.generateRandomString(6);
  @override
  late final LiveRoomController liveController;
  late final PlPlayerController plPlayerController;
  bool get isFullScreen => plPlayerController.isFullScreen.value;
  @override
  ThemeData get pageTheme => ThemeUtils.darkTheme;
  @override
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  ColorScheme get colorScheme => ThemeUtils.darkTheme.colorScheme;
  @override
  FansMedalController get medalController => liveController.medalController;

  late final GlobalKey pageKey = GlobalKey();
  late final GlobalKey chatKey = GlobalKey();
  late final GlobalKey scKey = GlobalKey();
  late final GlobalKey playerKey = GlobalKey();
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  final colorScheme = ThemeUtils.darkTheme.colorScheme;
  @override
  FansMedalController get medalController => liveController.medalController;

  AnimationController? _toolbarAnimCtr;
  AnimationController get toolbarAnimCtr =>
      _toolbarAnimCtr ??= AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 100),
      );

  late bool isPortrait;
  late EdgeInsets padding;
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
    addObserverMobile(this);
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    liveController = Get.put(
      LiveRoomController(heroTag),
      tag: heroTag,
    );
=======
    liveController = Get.put(LiveRoomController(heroTag), tag: heroTag);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    liveController = Get.put(LiveRoomController(heroTag), tag: heroTag);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    liveController = Get.put(LiveRoomController(heroTag), tag: heroTag);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    plPlayerController = liveController.plPlayerController
      ..addStatusLister(playerListener);
    _setPlayCallBack();
    if (plPlayerController.removeSafeArea) {
      hideSystemBar();
    }
  }

  void _setPlayCallBack() {
    PlPlayerController.setPlayCallBack(
      plPlayerController.play,
      playOwner: _playOwner,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (plPlayerController.removeSafeArea) {
      padding = .zero;
    } else {
      padding = MediaQuery.viewPaddingOf(context);
    }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final size = MediaQuery.sizeOf(context);
    maxWidth = size.width;
    maxHeight = size.height;
    isWindowMode = MaxScreenSize.isWindowMode(
      width: maxWidth * plPlayerController.uiScale,
      height: maxHeight * plPlayerController.uiScale,
    );
    isPortrait = size.isPortrait;
    plPlayerController.screenRatio = maxHeight / maxWidth;
=======
    isPortrait = GlobalData().horizontalScreen
        ? MediaQuery.isPortraitOf(context)
        : true;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    isPortrait = GlobalData().horizontalScreen
        ? MediaQuery.isPortraitOf(context)
        : true;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    isPortrait = GlobalData().horizontalScreen
        ? MediaQuery.isPortraitOf(context)
        : true;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  void _onPushPopupRoute() {
    liveController.isPlaying = plPlayerController.playerStatus.isPlaying;
  }

  void _onPopPopupRoute() {
    if (!mounted) return;
    if (PlPlayerController.playOwner != _playOwner) {
      _onPopNext();
    }
  }

  @override
  void didPopNext() {
    addObserverMobile(this);
    _onPopNext();
    super.didPopNext();
  }

  Future<void> _onPopNext() async {
    if (!plPlayerController.isLive) {
      plPlayerController.isLive = true;
      liveController.isLoaded.refresh();
    }
    plPlayerController.danmakuController = liveController.danmakuController;
    _setPlayCallBack();
    liveController.startService(startDM: false);
    if (plPlayerController.playerStatus.isPlaying &&
        plPlayerController.cid == null) {
      liveController
        ..danmakuController?.resume()
        ..startLiveMsgStream();
    } else {
      final shouldPlay = liveController.isPlaying ?? false;
      if (shouldPlay) {
        liveController
          ..danmakuController?.resume()
          ..startLiveMsgStream();
      }
      await liveController.playerInit(autoplay: shouldPlay);
    }
    if (!mounted) return;
    plPlayerController.addStatusLister(playerListener);
  }

  @override
  void didPushNext() {
    removeObserverMobile(this);
    plPlayerController.removeStatusLister(playerListener);
    liveController
      ..danmakuController?.clear()
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      ..stopService()
=======
      ..stopService(stopTrace: false)
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      ..stopService(stopTrace: false)
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      ..stopService(stopTrace: false)
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      ..isPlaying = plPlayerController.playerStatus.isPlaying;
    super.didPushNext();
  }

  void playerListener(PlayerStatus status) {
    if (status.isPlaying) {
      liveController
        ..danmakuController?.resume()
        ..startService();
    } else {
      liveController
        ..danmakuController?.pause()
        ..stopService();
    }
  }

  @override
  void dispose() {
    removeObserverMobile(this);
    videoPlayerServiceHandler?.onVideoDetailDispose(heroTag);
    if (Platform.isAndroid && !plPlayerController.setSystemBrightness) {
      ScreenBrightnessPlatform.instance.resetApplicationScreenBrightness();
    }
    PlPlayerController.setPlayCallBack(null);
    plPlayerController
      ..removeStatusLister(playerListener)
      ..dispose();
    Get.delete<LiveEmotePanelController>(tag: liveController.roomId.toString());
    for (final e in LiveContributionRankType.values) {
      Get.delete<ContributionRankController>(
        tag: '${liveController.roomId}${e.name}',
      );
    }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
    _toolbarAnimCtr?.dispose();
    _toolbarAnimCtr = null;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    _toolbarAnimCtr?.dispose();
    _toolbarAnimCtr = null;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    _toolbarAnimCtr?.dispose();
    _toolbarAnimCtr = null;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (plPlayerController.visible = state == .resumed) {
      if (!plPlayerController.showDanmaku) {
        liveController
          ..refreshMsgIfNeeded()
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          ..startService(startDM: false);
        plPlayerController.showDanmaku = true;
      }
    } else if (state == .paused) {
      liveController.stopService(stopDM: false);
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          ..startService(startTrace: false, startDM: false);
        plPlayerController.showDanmaku = true;
      }
    } else if (state == .paused) {
      liveController.stopService(stopTrace: false, stopDM: false);
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      plPlayerController
        ..showDanmaku = false
        ..danmakuController?.clear();
    }
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  late double maxWidth;
  late double maxHeight;
  bool isWindowMode = false;
  late EdgeInsets padding;
  late bool isPortrait;

  @override
  Widget build(BuildContext context) {
    Widget child;
    if (Platform.isAndroid && AndroidHelper.isPipMode) {
      child = videoPlayerPanel(
        isFullScreen,
        width: maxWidth,
        height: maxHeight,
        isPipMode: true,
        needDm: !plPlayerController.pipNoDanmaku,
      );
    } else {
      child = childWhenDisabled;
    }
=======
  @override
  Widget build(BuildContext context) {
    Widget child = Obx(_onBuild);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  @override
  Widget build(BuildContext context) {
    Widget child = Obx(_onBuild);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  @override
  Widget build(BuildContext context) {
    Widget child = Obx(_onBuild);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    if (plPlayerController.keyboardControl) {
      child = PlayerFocus(
        plPlayerController: plPlayerController,
        onSendDanmaku: liveController.onSendDanmaku,
        onRefresh: liveController.queryLiveUrl,
        child: child,
      );
    }
    return Theme(data: pageTheme, child: child);
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget videoPlayerPanel(
    bool isFullScreen, {
    required double width,
    required double height,
    bool isPipMode = false,
    Color fill = Colors.black,
    Alignment alignment = Alignment.center,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _playerBuilder(Alignment alignment, bool needDm, bool isPipMode) {
    if (liveController.isLoaded.value && plPlayerController.isLive) {
      final roomInfoH5 = liveController.roomInfoH5.value;
      return PLVideoPlayer(
        alignment: alignment,
        plPlayerController: plPlayerController,
        toolbarAnimCtr: toolbarAnimCtr,
        headerControl: LiveHeaderControl(
          toolbarAnimCtr: toolbarAnimCtr,
          title: roomInfoH5?.roomInfo?.title,
          upName: roomInfoH5?.anchorInfo?.baseInfo?.uname,
          plPlayerController: plPlayerController,
          onSendDanmaku: liveController.onSendDanmaku,
          onPlayAudio: liveController.queryLiveUrl,
          isPortrait: isPortrait,
          liveController: liveController,
          onlineWidget: onlineWidget,
        ),
        bottomControl: BottomControl(
          plPlayerController: plPlayerController,
          liveRoomCtr: liveController,
          onRefresh: liveController.queryLiveUrl,
        ),
        danmuWidget: !needDm
            ? null
            : AnimatedOpacity(
                opacity: plPlayerController.enableShowLiveDanmaku.value
                    ? plPlayerController.danmakuOpacity.value
                    : 0,
                duration: const Duration(milliseconds: 100),
                child: LiveDanmaku(
                  liveRoomController: liveController,
                  plPlayerController: plPlayerController,
                  isFullScreen: isFullScreen,
                  isPipMode: isPipMode,
                ),
              ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget videoPlayerPanel(
    bool isFullScreen, {
    bool isPipMode = false,
    Alignment alignment = .center,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    bool needDm = true,
  }) {
    if (liveController.enableFSSC &&
        !isFullScreen &&
        !plPlayerController.isDesktopPip) {
      liveController.fsSC.value = null;
    }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    liveController.isFullScreen = isFullScreen;
    Widget player = Obx(
      key: playerKey,
      () {
        if (liveController.isLoaded.value && plPlayerController.isLive) {
          final roomInfoH5 = liveController.roomInfoH5.value;
          return PLVideoPlayer(
            maxWidth: width,
            maxHeight: height,
            fill: fill,
            alignment: alignment,
            plPlayerController: plPlayerController,
            headerControl: LiveHeaderControl(
              key: liveController.headerKey,
              title: roomInfoH5?.roomInfo?.title,
              upName: roomInfoH5?.anchorInfo?.baseInfo?.uname,
              plPlayerController: plPlayerController,
              onSendDanmaku: liveController.onSendDanmaku,
              onPlayAudio: liveController.queryLiveUrl,
              isPortrait: isPortrait,
              liveController: liveController,
              onlineWidget: onlineWidget,
            ),
            bottomControl: BottomControl(
              plPlayerController: plPlayerController,
              liveRoomCtr: liveController,
              onRefresh: liveController.queryLiveUrl,
            ),
            danmuWidget: !needDm
                ? null
                : LiveDanmaku(
                    liveRoomController: liveController,
                    plPlayerController: plPlayerController,
                    isFullScreen: isFullScreen,
                    isPipMode: plPlayerController.isDesktopPip || isPipMode,
                    size: Size(width, height),
                  ),
          );
        }
        return const SizedBox.shrink();
      },
    );
    if (liveController.showSuperChat &&
        liveController.enableFSSC &&
        (isFullScreen || plPlayerController.isDesktopPip)) {
      player = Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: player),
          if (kDebugMode) ...[
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    Widget player = Obx(
      () => LivePlayerLayout(
        scWidth: fullScreenSCWidth,
        padding: padding.left,
        player: _playerBuilder(alignment, needDm, isPipMode),
        sc: liveController.enableFSSC && isFullScreen ? _buildFSSC() : null,
      ),
    );
    if (kDebugMode && liveController.enableFSSC) {
      player = Stack(
        clipBehavior: .none,
        children: [
          Positioned.fill(child: player),
          if (isFullScreen) ...[
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            Positioned(
              top: 50,
              right: 0,
              child: TextButton(
                onPressed: () {
                  final item = SuperChatItem.random;
                  liveController
                    ..fsSC.value = item
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                    ..addDm(item);
=======
                    ..addDm(item)
                    ..superChatMsg.insert(0, item);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                    ..addDm(item)
                    ..superChatMsg.insert(0, item);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                    ..addDm(item)
                    ..superChatMsg.insert(0, item);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                },
                child: const Text('add superchat'),
              ),
            ),
            Positioned(
              right: 0,
              top: 90,
              child: TextButton(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                onPressed: () {
                  liveController.fsSC.value = null;
                },
=======
                onPressed: () => liveController.fsSC.value = null,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                onPressed: () => liveController.fsSC.value = null,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                onPressed: () => liveController.fsSC.value = null,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                child: const Text('remove superchat'),
              ),
            ),
          ],
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          Positioned(
            left: padding.left + 25,
            bottom: 25,
            width: fullScreenSCWidth,
            child: Obx(() {
              final item = liveController.fsSC.value;
              if (item == null) {
                return const SizedBox.shrink();
              }
              try {
                Widget child = ExtraHitTestStack(
                  key: ValueKey(item.id),
                  clipBehavior: Clip.none,
                  children: [
                    SuperChatCard(
                      item: item,
                      onRemove: () => liveController.fsSC.value = null,
                      onReport: () => liveController.reportSC(item),
                    ),
                    Positioned(
                      right: -6,
                      top: -6,
                      child: iconButton(
                        size: 24,
                        iconSize: 14,
                        bgColor: const Color(0xEEFFFFFF),
                        iconColor: Colors.black54,
                        icon: const Icon(Icons.clear),
                        onPressed: () => liveController.fsSC.value = null,
                      ),
                    ),
                  ],
                );
                if (liveController.fsSCOpacity != 1.0) {
                  child = Opacity(
                    opacity: liveController.fsSCOpacity,
                    child: child,
                  );
                }
                if (liveController.fsSCScale != 1.0) {
                  child = Transform.scale(
                    alignment: .bottomLeft,
                    scale: liveController.fsSCScale,
                    child: child,
                  );
                }
                return child;
              } catch (_) {
                if (kDebugMode) rethrow;
                return const SizedBox.shrink();
              }
            }),
          ),
        ],
      );
    }
    return popScope(
      canPop: !isFullScreen && !plPlayerController.isDesktopPip,
      onPopInvokedWithResult: plPlayerController.onPopInvokedWithResult,
      child: player,
    );
  }

  Widget get childWhenDisabled {
    return Obx(() {
      final isFullScreen = this.isFullScreen || plPlayerController.isDesktopPip;
      return Stack(
        clipBehavior: Clip.none,
        children: [
          const SizedBox.expand(child: ColoredBox(color: Colors.black)),
          if (!isFullScreen)
            Obx(
              () {
                final appBackground =
                    liveController.roomInfoH5.value?.roomInfo?.appBackground;
                Widget child;
                if (appBackground != null && appBackground.isNotEmpty) {
                  child = CachedNetworkImage(
                    fit: BoxFit.cover,
                    width: maxWidth,
                    height: maxHeight,
                    gaplessPlayback: true,
                    memCacheWidth: maxWidth.cacheSize(context),
                    imageUrl: ImageUtils.safeThumbnailUrl(appBackground),
                    placeholder: (_, _) => const SizedBox.shrink(),
                  );
                } else {
                  child = Image.asset(
                    Assets.livingBackground,
                    fit: BoxFit.cover,
                    width: maxWidth,
                    height: maxHeight,
                    gaplessPlayback: true,
                    cacheWidth: maxWidth.cacheSize(context),
                  );
                }
                return Positioned.fill(
                  child: Opacity(opacity: 0.6, child: child),
                );
              },
            ),
          ScaffoldLayout(
            appBar: isWindowMode && isFullScreen && !isPortrait
                ? null
                : _buildAppBar(isFullScreen),
            body: isPortrait
                ? Obx(
                    () {
                      if (liveController.isPortrait.value) {
                        return _buildPP(isFullScreen);
                      }
                      return _buildPH(isFullScreen);
                    },
                  )
                : _buildBodyH(isFullScreen),
          ),
        ],
      );
    });
  }

  Widget _buildPH(bool isFullScreen) {
    final height = maxWidth / Style.aspectRatio16x9;
    final videoHeight = isFullScreen
        ? maxHeight - (isWindowMode && !isPortrait ? 0 : padding.top)
        : height;
    final bottomHeight = maxHeight - padding.top - height - kToolbarHeight;
    return Column(
      children: [
        SizedBox(
          width: maxWidth,
          height: videoHeight,
          child: videoPlayerPanel(
            isFullScreen,
            width: maxWidth,
            height: videoHeight,
          ),
        ),
        Offstage(
          offstage: isFullScreen,
          child: SizedBox(
            width: maxWidth,
            height: max(0, bottomHeight),
            child: _buildBottomWidget,
          ),
        ),
      ],
    );
  }

  Widget _buildPP(bool isFullScreen) {
    final bottomHeight = 70 + padding.bottom;
    final videoHeight = isFullScreen
        ? maxHeight - (isWindowMode && !isPortrait ? 0 : padding.top)
        : maxHeight - bottomHeight;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          bottom: isFullScreen ? 0 : bottomHeight,
          child: videoPlayerPanel(
            width: maxWidth,
            height: videoHeight,
            isFullScreen,
            needDm: isFullScreen,
            alignment: isFullScreen ? Alignment.center : Alignment.topCenter,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 55 + bottomHeight,
          height: maxHeight * 0.32,
          child: Offstage(
            offstage: isFullScreen,
            child: _buildChatWidget(true),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: bottomHeight,
          child: Offstage(
            offstage: isFullScreen,
            child: _buildInputWidget,
          ),
        ),
      ],
    );
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        ],
      );
    }
    return SimpleColoredBox(
      isAntiAlias: false,
      color: !isPortrait || isFullScreen ? Colors.transparent : Colors.black,
      child: popScope(
        canPop: !isFullScreen && !plPlayerController.isDesktopPip,
        onPopInvokedWithResult: plPlayerController.onPopInvokedWithResult,
        child: player,
      ),
    );
  }

  Widget? _buildFSSC() {
    final item = liveController.fsSC.value;
    if (item == null) return null;

    Widget child = ExtraHitTestStack(
      clipBehavior: .none,
      children: [
        SuperChatCard(
          item: item,
          onRemove: () => liveController.fsSC.value = null,
          onReport: () => liveController.reportSC(item),
        ),
        Positioned(
          right: -6,
          top: -6,
          child: iconButton(
            size: 24,
            iconSize: 14,
            bgColor: const Color(0xEEFFFFFF),
            iconColor: Colors.black54,
            icon: const Icon(Icons.clear),
            onPressed: () => liveController.fsSC.value = null,
          ),
        ),
      ],
    );
    if (liveController.fsSCOpacity != 1.0) {
      child = Opacity(
        opacity: liveController.fsSCOpacity,
        child: child,
      );
    }
    if (liveController.fsSCScale != 1.0) {
      child = Transform.scale(
        alignment: .bottomLeft,
        scale: liveController.fsSCScale,
        child: child,
      );
    }
    return child;
  }

  Widget _buildBackground() {
    final appBackground =
        liveController.roomInfoH5.value?.roomInfo?.appBackground;

    if (appBackground != null && appBackground.isNotEmpty) {
      return Opacity(
        opacity: 0.6,
        child: CachedNetworkImage(
          fit: .cover,
          gaplessPlayback: true,
          imageUrl: ImageUtils.safeThumbnailUrl(appBackground, quality: 60),
        ),
      );
    } else {
      return ResizedImage.asset(
        fit: .cover,
        gaplessPlayback: true,
        Assets.livingBackground,
      );
    }
  }

  Widget _onBuild() {
    final isPipMode =
        (Platform.isAndroid && AndroidHelper.isPipMode) ||
        plPlayerController.isDesktopPip;
    final isFullScreen = this.isFullScreen || isPipMode;

    final background = Obx(_buildBackground);

    final isVertical = liveController.isVertical.value;
    final isPP = isPortrait && isVertical;
    final Alignment alignment;
    final bool needDm;
    if (isPP && !isFullScreen) {
      alignment = .topCenter;
      needDm = false;
    } else {
      alignment = .center;
      needDm = true;
    }

    return LiveRoomLayout(
      padding: padding,
      appBar: _buildAppBar(isFullScreen),
      chat: _buildChatWidget(isPP: isPP),
      player: videoPlayerPanel(
        isFullScreen,
        alignment: alignment,
        needDm: needDm,
        isPipMode: isPipMode,
      ),
      input: _buildInputWidget(),
      background: background,
      isVertical: isVertical,
      isPortrait: isPortrait,
      isFullScreen: isFullScreen,
    );
  }

  Widget _onlineBuilder() {
    if (liveController.onlineCount.value case final onlineCount?) {
      return Text(
        '高能观众($onlineCount)',
        style: const TextStyle(fontSize: 12, color: Colors.white),
      );
    }
    return const SizedBox.shrink();
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  Widget get onlineWidget => GestureDetector(
    onTap: _showRank,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    child: Obx(() {
      if (liveController.onlineCount.value case final onlineCount?) {
        return Text(
          '高能观众($onlineCount)',
          style: const TextStyle(fontSize: 12, color: Colors.white),
        );
      }
      return const SizedBox.shrink();
    }),
=======
    child: Obx(_onlineBuilder),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    child: Obx(_onlineBuilder),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    child: Obx(_onlineBuilder),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  );

  void _showRank() {
    if (liveController.ruid case final ruid?) {
      _onPushPopupRoute();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      final heightFactor = PlatformUtils.isMobile && !isPortrait ? 1.0 : 0.7;
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      showModalBottomSheet(
        context: context,
        useSafeArea: true,
        clipBehavior: .hardEdge,
        isScrollControlled: true,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        constraints: const BoxConstraints(maxWidth: 450),
        builder: (context) => FractionallySizedBox(
          widthFactor: 1.0,
          heightFactor: heightFactor,
=======
        constraints: const BoxConstraints(),
        builder: (context) => ModalBottomSheetLayout.all(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        constraints: const BoxConstraints(),
        builder: (context) => ModalBottomSheetLayout.all(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        constraints: const BoxConstraints(),
        builder: (context) => ModalBottomSheetLayout.all(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          child: ContributionRankPanel(
            ruid: ruid,
            roomId: liveController.roomId,
          ),
        ),
      ).whenComplete(_onPopPopupRoute);
    }
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  PreferredSizeWidget _buildAppBar(bool isFullScreen) {
    return AppBar(
      primary: !plPlayerController.removeSafeArea,
      toolbarHeight: isFullScreen ? 0 : null,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      titleTextStyle: const TextStyle(color: Colors.white),
      title: isFullScreen || plPlayerController.isDesktopPip
          ? null
          : Obx(
              () {
                RoomInfoH5Data? roomInfoH5 = liveController.roomInfoH5.value;
                if (roomInfoH5 == null) {
                  return const SizedBox.shrink();
                }
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () =>
                      Get.toNamed('/member?mid=${roomInfoH5.roomInfo?.uid}'),
                  child: Row(
                    spacing: 10,
                    mainAxisSize: .min,
                    children: [
                      NetworkImgLayer(
                        width: 34,
                        height: 34,
                        type: .avatar,
                        src: roomInfoH5.anchorInfo!.baseInfo!.face,
                      ),
                      Flexible(
                        child: Column(
                          spacing: 1,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              spacing: 10,
                              mainAxisSize: .min,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Flexible(
                                  child: Text(
                                    roomInfoH5.anchorInfo!.baseInfo!.uname!,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                onlineWidget,
                              ],
                            ),
                            Row(
                              spacing: 10,
                              mainAxisSize: .min,
                              children: [
                                liveController.watchedWidget,
                                liveController.timeWidget,
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
      actions: [
        // IconButton(
        //   tooltip: '刷新',
        //   onPressed: liveController.queryLiveUrl,
        //   icon: const Icon(Icons.refresh, size: 20),
        // ),
        PopupMenuButton(
          icon: const Icon(Icons.more_vert, size: 20),
          itemBuilder: (BuildContext context) {
            final liveUrl =
                'https://live.bilibili.com/${liveController.roomId}';
            return [
              if (kDebugMode || liveController.isMainLogin)
                PopupMenuItem(
                  onTap: () => Get.key.currentState!.push(
                    PublishRoute(
                      transitionDuration: const Duration(milliseconds: 120),
                      transitionBuilder: (_, animation, _, child) =>
                          FadeTransition(opacity: animation, child: child),
                      pageBuilder: (_, _, _) => SafeArea(
                        child: Align(
                          heightFactor: 1.0,
                          alignment: .bottomCenter,
                          child: ConstrainedBox(
                            constraints: const .new(maxWidth: 600),
                            child: WebviewPage(
                              url: liveController.fansPanelUrl,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  child: const Row(
                    spacing: 10,
                    mainAxisSize: .min,
                    children: [
                      Icon(Icons.favorite_border, size: 19),
                      Text('粉丝团'),
                    ],
                  ),
                ),
              PopupMenuItem(
                onTap: () => Utils.copyText(liveUrl),
                child: const Row(
                  spacing: 10,
                  mainAxisSize: .min,
                  children: [
                    Icon(Icons.copy, size: 19),
                    Text('复制链接'),
                  ],
                ),
              ),
              if (PlatformUtils.isMobile)
                PopupMenuItem(
                  onTap: () => ShareUtils.shareText(liveUrl),
                  child: const Row(
                    spacing: 10,
                    mainAxisSize: .min,
                    children: [
                      Icon(Icons.share, size: 19),
                      Text('分享直播间'),
                    ],
                  ),
                ),
              PopupMenuItem(
                onTap: () => PageUtils.inAppWebview(liveUrl, off: true),
                child: const Row(
                  spacing: 10,
                  mainAxisSize: .min,
                  children: [
                    Icon(Icons.open_in_browser, size: 19),
                    Text('浏览器打开'),
                  ],
                ),
              ),
              if (liveController.roomInfoH5.value != null)
                PopupMenuItem(
                  onTap: () {
                    try {
                      RoomInfoH5Data roomInfo =
                          liveController.roomInfoH5.value!;
                      PageUtils.pmShare(
                        this.context,
                        content: {
                          "cover": roomInfo.roomInfo!.cover!,
                          "sourceID": liveController.roomId.toString(),
                          "title": roomInfo.roomInfo!.title!,
                          "url": liveUrl,
                          "authorID": roomInfo.roomInfo!.uid.toString(),
                          "source": "直播",
                          "desc": roomInfo.roomInfo!.title!,
                          "author": roomInfo.anchorInfo!.baseInfo!.uname,
                        },
                      );
                    } catch (e) {
                      SmartDialog.showToast(e.toString());
                    }
                  },
                  child: const Row(
                    spacing: 10,
                    mainAxisSize: .min,
                    children: [
                      Icon(Icons.forward_to_inbox, size: 19),
                      Text('分享至消息'),
                    ],
                  ),
                ),
            ];
          },
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _buildTitle() {
    final roomInfoH5 = liveController.roomInfoH5.value;
    if (roomInfoH5 == null) return const SizedBox.shrink();
    return GestureDetector(
      behavior: .opaque,
      onTap: () => Get.toNamed('/member?mid=${roomInfoH5.roomInfo?.uid}'),
      child: Row(
        spacing: 10,
        mainAxisSize: .min,
        children: [
          NetworkImgLayer(
            width: 34,
            height: 34,
            type: .avatar,
            src: roomInfoH5.anchorInfo!.baseInfo!.face,
          ),
          Flexible(
            child: Column(
              spacing: 1,
              crossAxisAlignment: .start,
              children: [
                Row(
                  spacing: 10,
                  mainAxisSize: .min,
                  crossAxisAlignment: .end,
                  children: [
                    Flexible(
                      child: Text(
                        roomInfoH5.anchorInfo!.baseInfo!.uname!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    onlineWidget,
                  ],
                ),
                Row(
                  spacing: 10,
                  mainAxisSize: .min,
                  children: [
                    liveController.watchedWidget,
                    liveController.timeWidget,
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(bool isFullScreen) {
    return AppBar(
      leading: Center(
        child: iconButton(
          size: _kBtnSize,
          iconSize: _kBtnIconSize,
          tooltip: '返回',
          onPressed: Get.back,
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      leadingWidth: 40,
      toolbarHeight: isFullScreen ? 0 : null,
      backgroundColor: Colors.transparent,
      title: isFullScreen ? null : Obx(_buildTitle),
      actions: [
        SizedBox.square(
          dimension: _kBtnSize,
          child: PopupMenuButton(
            padding: .zero,
            iconColor: Colors.white,
            icon: const Icon(Icons.more_vert, size: _kBtnIconSize),
            itemBuilder: (context) => _menuItems,
          ),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        ),
      ],
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildBodyH(bool isFullScreen) {
    double videoWidth =
        clampDouble(maxHeight / maxWidth * 1.08, 0.56, 0.7) * maxWidth;
    final rightWidth = min(400.0, maxWidth - videoWidth - padding.horizontal);
    videoWidth = maxWidth - rightWidth - padding.horizontal;
    final videoHeight = maxHeight - padding.top - kToolbarHeight;
    final width = isFullScreen ? maxWidth : videoWidth;
    final height = isFullScreen
        ? maxHeight - (isWindowMode && !isPortrait ? 0 : padding.top)
        : videoHeight;
    return Padding(
      padding: isFullScreen
          ? EdgeInsets.zero
          : EdgeInsets.only(left: padding.left, right: padding.right),
      child: Row(
        children: [
          Container(
            width: width,
            height: height,
            // 全屏时容器已经铺满，再留 padding.bottom 会顶掉一截视频高度，
            // 表现为底部一条黑边（顶部没有）。全屏应直接铺到边缘。
            margin: isFullScreen
                ? EdgeInsets.zero
                : EdgeInsets.only(bottom: padding.bottom),
            child: videoPlayerPanel(
              isFullScreen,
              fill: Colors.transparent,
              width: width,
              height: height,
            ),
          ),
          Offstage(
            offstage: isFullScreen,
            child: SizedBox(
              width: rightWidth,
              height: videoHeight,
              child: _buildBottomWidget,
            ),
          ),
        ],
      ),
    );
  }

  Widget get _buildBottomWidget => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: _buildChatWidget()),
      _buildInputWidget,
    ],
  );

  Widget _buildChatWidget([bool isPP = false]) {
    Widget chat() => LiveRoomChatPanel(
      key: chatKey,
      isPP: isPP,
      liveRoomController: liveController,
    );
    return Padding(
      padding: .only(bottom: 12, top: isPortrait ? 12 : 0),
      child: liveController.showSuperChat
          ? PageView(
              key: pageKey,
              controller: liveController.pageController,
              physics: tabBarScrollPhysics,
              onPageChanged: liveController.pageIndex.call,
              horizontalDragGestureRecognizer:
                  CustomHorizontalDragGestureRecognizer.new,
              children: [
                KeepAliveWrapper(child: chat()),
                SuperChatPanel(
                  key: scKey,
                  controller: liveController,
                ),
              ],
            )
          : chat(),
    );
  }

  Widget get _buildInputWidget {
    final child = Container(
      padding: .only(top: 5, left: 10, right: 10, bottom: padding.bottom),
      height: 70 + padding.bottom,
      decoration: const BoxDecoration(
        borderRadius: .vertical(top: .circular(20)),
        border: Border(top: BorderSide(color: Color(0x1AFFFFFF))),
        color: Color(0x1AFFFFFF),
      ),
      child: GestureDetector(
        onTap: liveController.onSendDanmaku,
        behavior: .opaque,
        child: Padding(
          padding: const .only(top: 5, bottom: 10),
          child: Align(
            alignment: .topCenter,
            child: Row(
              spacing: 6,
              children: [
                Obx(
                  () {
                    final enableShowLiveDanmaku =
                        plPlayerController.enableShowLiveDanmaku.value;
                    return SizedBox(
                      width: 34,
                      height: 34,
                      child: IconButton(
                        style: IconButton.styleFrom(padding: .zero),
                        onPressed: liveController.toggleDanmaku,
                        icon: enableShowLiveDanmaku
                            ? const Icon(
                                size: 22,
                                CustomIcons.dm_on,
                                color: baseWhite,
                              )
                            : const Icon(
                                size: 22,
                                CustomIcons.dm_off,
                                color: baseWhite,
                              ),
                      ),
                    );
                  },
                ),
                ?medalBtn,
                const Expanded(
                  child: Text('发送弹幕', style: TextStyle(color: baseWhite)),
                ),
                Builder(
                  builder: (context) {
                    final isLogin = kDebugMode || liveController.isMainLogin;
                    final colorScheme = ColorScheme.of(context);
                    return Material(
                      type: MaterialType.transparency,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          InkWell(
                            overlayColor: _overlayColor(colorScheme),
                            customBorder: const CircleBorder(),
                            onTap: isLogin
                                ? null
                                : liveController.toastNotLogin,
                            onTapDown: isLogin
                                ? liveController.onLikeTapDown
                                : null,
                            onTapUp: isLogin
                                ? liveController.onLikeTapUp
                                : null,
                            onTapCancel: isLogin
                                ? liveController.onLikeTapUp
                                : null,
                            child: const SizedBox.square(
                              dimension: 34,
                              child: Icon(
                                size: 22,
                                color: baseWhite,
                                Icons.thumb_up_off_alt,
                              ),
                            ),
                          ),
                          Positioned(
                            left: 30,
                            top: -12,
                            child: Obx(() {
                              final likeClickTime =
                                  liveController.likeClickTime.value;
                              if (likeClickTime == 0) {
                                return const SizedBox.shrink();
                              }
                              return AnimatedSwitcher(
                                duration: const Duration(milliseconds: 160),
                                transitionBuilder: (child, animation) {
                                  return ScaleTransition(
                                    scale: animation,
                                    child: child,
                                  );
                                },
                                child: Text(
                                  key: ValueKey(likeClickTime),
                                  'x$likeClickTime',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: colorScheme.isDark
                                        ? colorScheme.primary
                                        : colorScheme.inversePrimary,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(
                  width: 34,
                  height: 34,
                  child: IconButton(
                    style: IconButton.styleFrom(padding: EdgeInsets.zero),
                    onPressed: () => liveController.onSendDanmaku(true),
                    icon: const Icon(
                      size: 22,
                      color: baseWhite,
                      Icons.emoji_emotions_outlined,
                    ),
                  ),
                ),
              ],
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  List<PopupMenuItem> get _menuItems => [
    PopupMenuItem(
      height: 40,
      onTap: () => Utils.copyText(liveController.liveUrl),
      child: const Row(
        spacing: 10,
        mainAxisSize: .min,
        children: [
          Icon(Icons.copy, size: 19),
          Text('复制链接'),
        ],
      ),
    ),
    if (PlatformUtils.isMobile)
      PopupMenuItem(
        height: 40,
        onTap: () => ShareUtils.shareText(liveController.liveUrl),
        child: const Row(
          spacing: 10,
          mainAxisSize: .min,
          children: [
            Icon(Icons.share, size: 19),
            Text('分享直播间'),
          ],
        ),
      )
    else
      PopupMenuItem(
        height: 40,
        onTap: () => PageUtils.launchURL(liveController.liveUrl),
        child: const Row(
          spacing: 10,
          mainAxisSize: .min,
          children: [
            Icon(Icons.open_in_browser, size: 19),
            Text('网页打开'),
          ],
        ),
      ),
    if (liveController.roomInfoH5.value != null)
      PopupMenuItem(
        height: 40,
        onTap: () {
          try {
            RoomInfoH5Data roomInfo = liveController.roomInfoH5.value!;
            PageUtils.pmShare(
              context,
              content: {
                "cover": roomInfo.roomInfo!.cover!,
                "sourceID": liveController.roomId.toString(),
                "title": roomInfo.roomInfo!.title!,
                "url": liveController.liveUrl,
                "authorID": roomInfo.roomInfo!.uid.toString(),
                "source": "直播",
                "desc": roomInfo.roomInfo!.title!,
                "author": roomInfo.anchorInfo!.baseInfo!.uname,
              },
            );
          } catch (e) {
            SmartDialog.showToast(e.toString());
          }
        },
        child: const Row(
          spacing: 10,
          mainAxisSize: .min,
          children: [
            Icon(Icons.forward_to_inbox, size: 19),
            Text('分享至消息'),
          ],
        ),
      ),
  ];

  Widget _buildChatWidget({bool isPP = false}) {
    return PageView(
      controller: liveController.pageController,
      physics: tabBarScrollPhysics,
      onPageChanged: liveController.pageIndex.call,
      horizontalDragGestureRecognizer:
          CustomHorizontalDragGestureRecognizer.new,
      children: [
        LiveRoomChatPanel(
          isPP: isPP,
          liveRoomController: liveController,
        ),
        SuperChatPanel(controller: liveController),
      ],
    );
  }

  Widget _buildDmBtn() {
    final enableShowLiveDanmaku =
        plPlayerController.enableShowLiveDanmaku.value;
    return SizedBox.square(
      dimension: _kBtnSize,
      child: IconButton(
        style: const ButtonStyle(padding: WidgetStatePropertyAll(.zero)),
        onPressed: () {
          final newVal = !enableShowLiveDanmaku;
          plPlayerController.enableShowLiveDanmaku.value = newVal;
          GStorage.setting.put(SettingBoxKey.enableShowLiveDanmaku, newVal);
        },
        icon: enableShowLiveDanmaku
            ? const Icon(
                size: _kBtnIconSize,
                CustomIcons.dm_on,
                color: baseWhite,
              )
            : const Icon(
                size: _kBtnIconSize,
                CustomIcons.dm_off,
                color: baseWhite,
              ),
      ),
    );
  }

  Widget _buildInputWidget() {
    final child = DecoratedBox(
      decoration: const BoxDecoration(
        color: Colours.white10,
        borderRadius: .vertical(top: .circular(20)),
        border: Border(top: BorderSide(color: Colours.white10)),
      ),
      child: Padding(
        padding: const .only(top: 5, left: 10, right: 10),
        child: GestureDetector(
          behavior: .opaque,
          onTap: liveController.onSendDanmaku,
          child: Padding(
            padding: const .only(top: 5, bottom: 10),
            child: Align(
              alignment: .topCenter,
              child: Row(
                spacing: 6,
                children: [
                  Obx(_buildDmBtn),
                  ?medalBtn,
                  const Expanded(
                    child: Text('发送弹幕', style: TextStyle(color: baseWhite)),
                  ),
                  likeBtn(),
                  SizedBox.square(
                    dimension: _kBtnSize,
                    child: IconButton(
                      style: const ButtonStyle(
                        padding: WidgetStatePropertyAll(.zero),
                      ),
                      onPressed: () => liveController.onSendDanmaku(true),
                      icon: const Icon(
                        size: _kBtnIconSize,
                        color: baseWhite,
                        Icons.emoji_emotions_outlined,
                      ),
                    ),
                  ),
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
          ),
        ),
      ),
    );
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    if (liveController.showSuperChat) {
      return Stack(
        children: [
          child,
          Positioned(
            left: 0,
            top: 0,
            right: 0,
            child: Obx(
              () => _BorderIndicator(
                radius: const Radius.circular(20),
                isLeft: liveController.pageIndex.value == 0,
              ),
            ),
          ),
        ],
      );
    }
    return child;
  }

  WidgetStateProperty<Color?>? _overlayColor(ColorScheme colorScheme) =>
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return Stack(
      clipBehavior: .none,
      children: [
        child,
        Positioned(
          left: 0,
          top: 0,
          right: 0,
          child: Obx(
            () => _BorderIndicator(
              radius: const .circular(20),
              isLeft: liveController.pageIndex.value == 0,
            ),
          ),
        ),
      ],
    );
  }

  Widget likeBtn() {
    return Builder(
      builder: (context) {
        final isLogin = kDebugMode || liveController.isMainLogin;
        final colorScheme = ColorScheme.of(context);
        return Material(
          type: MaterialType.transparency,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              InkWell(
                overlayColor: _overlayColor(colorScheme),
                customBorder: const CircleBorder(),
                onTap: isLogin ? null : liveController.toastNotLogin,
                onTapDown: isLogin ? liveController.onLikeTapDown : null,
                onTapUp: isLogin ? liveController.onLikeTapUp : null,
                onTapCancel: isLogin ? liveController.onLikeTapUp : null,
                child: const SizedBox.square(
                  dimension: 34,
                  child: Icon(
                    size: 22,
                    color: baseWhite,
                    Icons.thumb_up_off_alt,
                  ),
                ),
              ),
              Positioned(
                left: 30,
                top: -12,
                child: Obx(() {
                  final likeClickTime = liveController.likeClickTime.value;
                  if (likeClickTime == 0) {
                    return const SizedBox.shrink();
                  }
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 160),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(
                        scale: animation,
                        child: child,
                      );
                    },
                    child: Text(
                      key: ValueKey(likeClickTime),
                      'x$likeClickTime',
                      style: TextStyle(
                        fontSize: 16,
                        color: colorScheme.isDark
                            ? colorScheme.primary
                            : colorScheme.inversePrimary,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  static WidgetStateProperty<Color?>? _overlayColor(ColorScheme colorScheme) =>
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        final color = states.contains(WidgetState.selected)
            ? colorScheme.primary
            : colorScheme.onSurfaceVariant;
        if (states.contains(WidgetState.pressed)) {
          return color.withValues(alpha: 0.1);
        } else if (states.contains(WidgetState.hovered)) {
          return color.withValues(alpha: 0.08);
        } else if (states.contains(WidgetState.focused)) {
          return color.withValues(alpha: 0.1);
        } else {
          return Colors.transparent;
        }
      });
}

class _BorderIndicator extends LeafRenderObjectWidget {
  const _BorderIndicator({
    required this.radius,
    required this.isLeft,
  });

  final Radius radius;
  final bool isLeft;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderBorderIndicator(
      radius: radius,
      isLeft: isLeft,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderBorderIndicator renderObject,
  ) {
    renderObject
      ..radius = radius
      ..isLeft = isLeft;
  }
}

class _RenderBorderIndicator extends RenderBox {
  _RenderBorderIndicator({
    required this._radius,
    required this._isLeft,
  });

  Radius _radius;
  Radius get radius => _radius;
  set radius(Radius value) {
    if (_radius == value) return;
    _radius = value;
    markNeedsLayout();
  }

  bool _isLeft;
  bool get isLeft => _isLeft;
  set isLeft(bool value) {
    if (_isLeft == value) return;
    _isLeft = value;
    markNeedsPaint();
  }

  @override
  void performLayout() {
    size = constraints.constrainDimensions(constraints.maxWidth, _radius.x);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final size = this.size;
    final canvas = context.canvas;
    final width = size.width / 2;

    BoxBorder.paintNonUniformBorder(
      canvas,
      Rect.fromLTWH(
        offset.dx + (_isLeft ? 0 : width),
        offset.dy,
        width,
        size.height,
      ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      borderRadius: BorderRadius.only(
=======
      borderRadius: .only(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      borderRadius: .only(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      borderRadius: .only(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        topLeft: _isLeft ? _radius : .zero,
        topRight: _isLeft ? .zero : _radius,
      ),
      textDirection: null,
      top: const BorderSide(),
      color: Colors.white38,
    );
  }
}

class LiveDanmaku extends StatefulWidget {
  final LiveRoomController liveRoomController;
  final PlPlayerController plPlayerController;
  final bool isPipMode;
  final bool isFullScreen;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  final Size size;
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  const LiveDanmaku({
    super.key,
    required this.liveRoomController,
    required this.plPlayerController,
    this.isPipMode = false,
    required this.isFullScreen,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    required this.size,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  });

  @override
  State<LiveDanmaku> createState() => _LiveDanmakuState();

  bool get notFullscreen => !isFullScreen || isPipMode;
}

class _LiveDanmakuState extends State<LiveDanmaku> {
  PlPlayerController get plPlayerController => widget.plPlayerController;

  @override
  void didUpdateWidget(LiveDanmaku oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.notFullscreen != widget.notFullscreen &&
        !DanmakuOptions.sameFontScale) {
      plPlayerController.danmakuController?.updateOption(
        DanmakuOptions.get(notFullscreen: widget.notFullscreen),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final option = DanmakuOptions.get(notFullscreen: widget.notFullscreen);
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return Obx(
      () => AnimatedOpacity(
        opacity: plPlayerController.enableShowLiveDanmaku.value
            ? plPlayerController.danmakuOpacity.value
            : 0,
        duration: const Duration(milliseconds: 100),
        child: DanmakuScreen<DanmakuExtra>(
          createdController: (e) {
            widget.liveRoomController.danmakuController =
                plPlayerController.danmakuController = e;
          },
          option: option,
          size: widget.size,
        ),
      ),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return DanmakuScreen<DanmakuExtra>(
      createdController: (e) => widget.liveRoomController.danmakuController =
          plPlayerController.danmakuController = e,
      option: option,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );
  }
}
