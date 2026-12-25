import 'package:PiliPlus/utils/storage_pref.dart';

class GlobalData {
  int imgQuality = Pref.picQuality;

  num? coins;

  void afterCoin(num coin) {
    if (coins != null) {
      coins = coins! - coin;
    }
  }

  Set<int> blackMids = Pref.blackMids;

  bool dynamicsWaterfallFlow = Pref.dynamicsWaterfallFlow;

  bool showMedal = Pref.showMedal;

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
  bool horizontalScreen = Pref.horizontalScreen;

>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  bool horizontalScreen = Pref.horizontalScreen;

>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  bool horizontalScreen = Pref.horizontalScreen;

>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  // 私有构造函数
  GlobalData._();

  // 单例实例
  static final GlobalData _instance = GlobalData._();

  // 获取全局实例
  factory GlobalData() => _instance;
}

extension IterableExt<E> on Iterable<E> {
  Iterable<E> whereNotBlocked(Object? /* mid */ Function(E element) test) =>
      where((e) => !GlobalData().blackMids.contains(test(e)));
}
