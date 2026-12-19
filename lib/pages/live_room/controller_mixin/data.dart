part of 'package:PiliPlus/pages/live_room/controller.dart';

mixin _LiveDataMixin on GetxController {
  final isLoaded = false.obs;

  int? ruid;
  int get roomId;
<<<<<<< HEAD
=======
  String get liveUrl => 'https://live.bilibili.com/$roomId';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
  late final int mid;
  late final bool isMainLogin;
  late final Account heartbeat;
  bool get isHeartbeatLogin => heartbeat.isLogin;

  DanmakuController<DanmakuExtra>? danmakuController;
  PlPlayerController get plPlayerController;

<<<<<<< HEAD
  late final RxBool isPortrait = false.obs;
=======
  late final RxBool isVertical = false.obs;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
  late final roomInfoH5 = Rxn<RoomInfoH5Data>();
  late List<LiveQuality> acceptQnList = [];
  late final Rxn<LiveQuality> currentQn = Rxn<LiveQuality>(
    PlatformUtils.isMobile || Platform.isLinux
        ? null
        : .fromCode(Pref.liveQuality),
  );

  bool? isPlaying;
  String? videoUrl;
  late bool isFullScreen = false;

  @override
  void onInit() {
    final mainAccount = Accounts.main;
    heartbeat = Accounts.heartbeat;
    isMainLogin = mainAccount.isLogin;
    mid = mainAccount.mid;
    super.onInit();
  }

  @override
  void onClose() {
    danmakuController = null;
    super.onClose();
  }
}
