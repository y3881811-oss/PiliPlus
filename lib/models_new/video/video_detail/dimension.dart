<<<<<<< HEAD
class Dimension {
  int? width;
  int? height;

<<<<<<< HEAD
<<<<<<< HEAD
  bool? get cacheWidth {
=======
  bool? get isCacheWidth {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  bool? get isCacheWidth {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
    if (width != null && height != null) {
      return width! <= height!;
    }
    return null;
  }

  bool get isVertical =>
      width != null && height != null ? height! > width! : false;

  Dimension({this.width, this.height});

  Dimension.fromJson(Map<String, dynamic> json) {
    if (json['rotate'] == 1) {
      width = json['height'] as int?;
      height = json['width'] as int?;
    } else {
      width = json['width'] as int?;
      height = json['height'] as int?;
    }
=======
import 'package:PiliPlus/common/style.dart';

typedef VideoLayoutInfo = ({
  bool isVertical,
  bool verticalLayout,
  double ratio,
});

class Dimension {
  final int width;
  final int height;

  bool? get isCacheWidth => width <= height;

  VideoLayoutInfo get layoutInfo => calcLayoutInfo(width, height);

  static const VideoLayoutInfo kVideoLayoutInfo = (
    isVertical: false,
    verticalLayout: false,
    ratio: Style.aspectRatio16x9,
  );

  static VideoLayoutInfo calcLayoutInfo(int width, int height) {
    final ratio = width / height;
    return (
      isVertical: height > width,
      verticalLayout: ratio < Style.aspectRatio16x9,
      ratio: ratio,
    );
  }

  Dimension({
    bool rotate = false,
    required int width,
    required int height,
  }) : width = rotate ? height : width,
       height = rotate ? width : height;

  static Dimension? fromJson(Map<String, dynamic> json) {
    try {
      return Dimension(
        rotate: json['rotate'] == 1,
        width: json['width'],
        height: json['height'],
      );
    } catch (_) {}
    return null;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  @override
  String toString() => 'width: $width, height: $height';
}
