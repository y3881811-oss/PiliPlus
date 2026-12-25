import 'package:PiliPlus/common/widgets/view_safe_area.dart';
import 'package:material_ui/material_ui.dart';

class AppBarAni extends StatelessWidget {
  const AppBarAni({
    super.key,
    required this.child,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    required this.controller,
=======
    required this.toolbarAnimCtr,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    required this.toolbarAnimCtr,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    required this.toolbarAnimCtr,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required this.isTop,
    required this.isFullScreen,
    required this.removeSafeArea,
  });

  final Widget child;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  final AnimationController controller;
=======
  final AnimationController toolbarAnimCtr;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  final AnimationController toolbarAnimCtr;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  final AnimationController toolbarAnimCtr;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  final bool isTop;
  final bool isFullScreen;
  final bool removeSafeArea;

  static final _topPos = Tween<Offset>(
    begin: const Offset(0.0, -1.0),
    end: Offset.zero,
  );

  static const _topDecoration = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: <Color>[
      Colors.transparent,
      Color(0xBF000000),
    ],
    tileMode: TileMode.mirror,
  );

  static final _bottomPos = Tween<Offset>(
    begin: const Offset(0, 1.2),
    end: Offset.zero,
  );

  static const _bottomDecoration = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[
      Colors.transparent,
      Color(0xBF000000),
    ],
    tileMode: TileMode.mirror,
  );

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      position: controller.drive(isTop ? _topPos : _bottomPos),
=======
      position: toolbarAnimCtr.drive(isTop ? _topPos : _bottomPos),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      position: toolbarAnimCtr.drive(isTop ? _topPos : _bottomPos),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      position: toolbarAnimCtr.drive(isTop ? _topPos : _bottomPos),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: isTop ? _topDecoration : _bottomDecoration,
        ),
        child: removeSafeArea
            ? child
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            : ViewSafeArea(
=======
            : ViewSafeArea.only(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            : ViewSafeArea.only(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            : ViewSafeArea.only(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                left: isFullScreen,
                right: isFullScreen,
                child: child,
              ),
      ),
    );
  }
}
