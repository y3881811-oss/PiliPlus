part of 'package:PiliPlus/pages/live_room/controller.dart';

mixin _LiveSizeMixin on GetxController, _LiveDataMixin {
  StreamSubscription? _sizeSub;

  void _onSizeChanged((int, int) value) {
    final isVertical = value.$2 > value.$1;
<<<<<<< HEAD
    isPortrait.value = isVertical;
=======
    this.isVertical.value = isVertical;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
    plPlayerController.isVertical = isVertical;
  }

  void _startSizeSub() {
<<<<<<< HEAD
    if (isPortrait.value) return;
=======
    if (isVertical.value) return;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
    _stopSizeSub();
    _sizeSub = plPlayerController.videoPlayerController?.stream.size.listen(
      _onSizeChanged,
    );
  }

  void _stopSizeSub() {
    _sizeSub?.cancel();
    _sizeSub = null;
  }

  @override
  void onClose() {
    _stopSizeSub();
    super.onClose();
  }
}
