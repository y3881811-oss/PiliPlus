class Cover {
  String? url;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD

  Cover({this.url});

  factory Cover.fromJson(Map<String, dynamic> json) => Cover(
    url: json['url'] as String?,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  num? width;
  num? height;

  bool get isCacheWidth =>
      width != null && height != null ? width! <= height! : true;

  Cover({
    this.url,
    this.width,
    this.height,
  });

  factory Cover.fromJson(Map<String, dynamic> json) => Cover(
    url: json['url'] as String?,
    width: json['width'] as num?,
    height: json['height'] as num?,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  );
}
