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
  }

  @override
  String toString() => 'width: $width, height: $height';
}
