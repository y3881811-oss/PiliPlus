import 'package:material_ui/material_ui.dart';

class ViewSliverSafeArea extends StatelessWidget {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  const ViewSliverSafeArea({
    super.key,
    required this.sliver,
    this.bottom = 100,
  });

  final Widget sliver;
  final double bottom;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  const ViewSliverSafeArea.only({
    super.key,
    this.minTop = 0,
    this.minLeft = 0,
    this.minRight = 0,
    this.minBottom = 0,
    this.left = false,
    this.right = false,
    this.bottom = false,
    this.sliver,
  });

  const ViewSliverSafeArea.all({
    super.key,
    this.minTop = 0,
    this.minLeft = 0,
    this.minRight = 0,
    this.minBottom = 100,
    this.sliver,
  }) : left = true,
       right = true,
       bottom = true;

  const ViewSliverSafeArea.bottom({
    super.key,
    this.minTop = 0,
    this.minLeft = 0,
    this.minRight = 0,
    this.minBottom = 100,
    this.left = false,
    this.right = false,
    this.sliver,
  }) : bottom = true;

  const ViewSliverSafeArea.horizontal({
    super.key,
    this.minTop = 0,
    this.minLeft = 0,
    this.minRight = 0,
    this.minBottom = 0,
    this.bottom = false,
    this.sliver,
  }) : left = true,
       right = true;

  final bool left;
  final bool right;
  final bool bottom;
  final double minTop;
  final double minLeft;
  final double minRight;
  final double minBottom;
  final Widget? sliver;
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
    return SliverPadding(
      padding: .only(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        left: padding.left,
        right: padding.right,
        bottom: padding.bottom + bottom,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        top: minTop,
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
      sliver: sliver,
    );
  }
}
