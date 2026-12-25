import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/member.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/models/common/member/contribute_type.dart';
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/models_new/space/space_archive/data.dart';
import 'package:PiliPlus/models_new/space/space_archive/item.dart';
import 'package:PiliPlus/pages/common/common_list_controller.dart';

class MemberComicController
    extends CommonListController<SpaceArchiveData, SpaceArchiveItem> {
  MemberComicController(this.mid);

  final int mid;

  int? count;

  @override
  void onInit() {
    super.onInit();
    queryData();
  }

  @override
  void checkIsEnd(int length) {
    if (count != null && length >= count!) {
      isEnd = true;
    }
  }

  @override
  List<SpaceArchiveItem>? getDataList(SpaceArchiveData response) {
    count = response.count;
    return response.item;
  }

  @override
  Future<LoadingState<SpaceArchiveData>> customGetData() =>
      MemberHttp.spaceArchive(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        type: ContributeType.comic,
        mid: mid,
=======
        type: .comic,
        mid: mid,
        pn: page,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        type: .comic,
        mid: mid,
        pn: page,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        type: .comic,
        mid: mid,
        pn: page,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      );
}
