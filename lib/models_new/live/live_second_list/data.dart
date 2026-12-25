import 'package:PiliPlus/models_new/live/live_feed_index/card_data_list_item.dart';
import 'package:PiliPlus/models_new/live/live_second_list/tag.dart';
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

class LiveSecondData {
  int? count;
  List<CardLiveItem>? cardList;
  List<LiveSecondTag>? newTags;

  LiveSecondData({
    this.count,
    this.cardList,
    this.newTags,
  });

  factory LiveSecondData.fromJson(Map<String, dynamic> json) => LiveSecondData(
    count: json['count'] as int?,
    cardList: (json['list'] as List<dynamic>?)
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        ?.map((e) => CardLiveItem.fromJson(e as Map<String, dynamic>))
=======
        ?.whereNotBlocked((e) => e['uid'])
        .map((e) => CardLiveItem.fromJson(e as Map<String, dynamic>))
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        ?.whereNotBlocked((e) => e['uid'])
        .map((e) => CardLiveItem.fromJson(e as Map<String, dynamic>))
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        ?.whereNotBlocked((e) => e['uid'])
        .map((e) => CardLiveItem.fromJson(e as Map<String, dynamic>))
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        .toList(),
    newTags: (json['new_tags'] as List<dynamic>?)
        ?.map((e) => LiveSecondTag.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}
