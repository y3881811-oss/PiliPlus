import 'package:PiliPlus/models_new/live/live_feed_index/card_list.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/utils/global_data.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/utils/global_data.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/utils/global_data.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

class LiveIndexData {
  List<LiveCardList>? cardList;
  int? hasMore;
  LiveCardList? followItem;
  LiveCardList? areaItem;

  LiveIndexData({
    this.cardList,
    this.hasMore,
  });

  LiveIndexData.fromJson(Map<String, dynamic> json) {
    if (json['card_list'] case final List list when list.isNotEmpty) {
      // banner_v2
      // my_idol_v1
      // area_entrance_v3
      // small_card_v1
      for (final json in list) {
        switch (json['card_type']) {
          case 'my_idol_v1':
            followItem = LiveCardList.fromJson(json);
            break;
          case 'area_entrance_v3':
            areaItem = LiveCardList.fromJson(json);
            break;
          case 'small_card_v1':
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
            final mid = json['card_data']?['small_card_v1']?['uid'];
            if (GlobalData().blackMids.contains(mid)) continue;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            final mid = json['card_data']?['small_card_v1']?['uid'];
            if (GlobalData().blackMids.contains(mid)) continue;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            final mid = json['card_data']?['small_card_v1']?['uid'];
            if (GlobalData().blackMids.contains(mid)) continue;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            (cardList ??= <LiveCardList>[]).add(LiveCardList.fromJson(json));
            break;
        }
      }
    }
    areaItem ??= LiveCardList.kAreaEntrance;
    hasMore = json['has_more'] as int?;
  }
}
