class Dimension {
  int? width;
  int? height;

<<<<<<< HEAD
  bool? get cacheWidth {
=======
  bool? get isCacheWidth {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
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
