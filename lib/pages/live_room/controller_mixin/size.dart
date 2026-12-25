part of 'package:PiliPlus/pages/live_room/controller.dart';

mixin _LiveSizeMixin on GetxController, _LiveDataMixin {
  StreamSubscription? _sizeSub;

  void _onSizeChanged((int, int) value) {
    final isVertical = value.$2 > value.$1;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    isPortrait.value = isVertical;
=======
    this.isVertical.value = isVertical;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    this.isVertical.value = isVertical;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    this.isVertical.value = isVertical;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    plPlayerController.isVertical = isVertical;
  }

  void _startSizeSub() {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    if (isPortrait.value) return;
=======
    if (isVertical.value) return;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    if (isVertical.value) return;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    if (isVertical.value) return;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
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
