import 'package:material_ui/material_ui.dart';

class ViewSafeArea extends StatelessWidget {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  const ViewSafeArea({
    super.key,
    this.top = false,
    this.left = true,
    this.right = true,
    required this.child,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  const ViewSafeArea.only({
    super.key,
    this.minTop = 0,
    this.minLeft = 0,
    this.minRight = 0,
    this.minBottom = 0,
    this.left = false,
    this.top = false,
    this.right = false,
    this.bottom = false,
    this.child,
  });

  const ViewSafeArea.horizontal({
    super.key,
    this.minTop = 0,
    this.minLeft = 0,
    this.minRight = 0,
    this.minBottom = 0,
    this.top = false,
    this.bottom = false,
    this.child,
  }) : left = true,
       right = true;

  const ViewSafeArea.top({
    super.key,
    this.minTop = 0,
    this.minLeft = 0,
    this.minRight = 0,
    this.minBottom = 0,
    this.left = false,
    this.right = false,
    this.bottom = false,
    this.child,
  }) : top = true;

  const ViewSafeArea.bottom({
    super.key,
    this.minTop = 0,
    this.minLeft = 0,
    this.minRight = 0,
    this.minBottom = 0,
    this.left = false,
    this.top = false,
    this.right = false,
    this.child,
  }) : bottom = true;

  const ViewSafeArea.fab({
    super.key,
    this.minTop = 0,
    this.minLeft = 0,
    this.minRight = 0,
    this.minBottom = 0,
    this.left = false,
    this.top = false,
    this.right = true,
    this.bottom = true,
    this.child,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  });

  final bool top;
  final bool left;
  final bool right;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  final Widget child;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  final bool bottom;
  final double minTop;
  final double minLeft;
  final double minRight;
  final double minBottom;
  final Widget? child;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.viewPaddingOf(context);
    return Padding(
      padding: .only(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        top: top ? padding.top : 0.0,
        left: left ? padding.left : 0.0,
        right: right ? padding.right : 0.0,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        top: top ? padding.top + minTop : minTop,
        left: left ? padding.left + minLeft : minLeft,
        right: right ? padding.right + minRight : minRight,
        bottom: bottom ? padding.bottom + minBottom : minBottom,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      ),
      child: child,
    );
  }
}
