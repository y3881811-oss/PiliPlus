import 'package:PiliPlus/models/common/later_view_type.dart';
<<<<<<< HEAD
import 'package:PiliPlus/utils/storage.dart';
import 'package:PiliPlus/utils/storage_key.dart';
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:get/get.dart';

class LaterBaseController extends GetxController {
=======
import 'package:PiliPlus/pages/common/play_all_btn_mixin.dart';
import 'package:get/get.dart';

class LaterBaseController extends GetxController with PlayAllBtnMixin {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
  RxBool enableMultiSelect = false.obs;
  RxInt checkedCount = 0.obs;

  RxList<int> counts = List.filled(LaterViewType.values.length, -1).obs;
<<<<<<< HEAD

  late double dx = 0;
  late final RxBool isPlayAll = Pref.enablePlayAll.obs;

  void setIsPlayAll(bool isPlayAll) {
    if (this.isPlayAll.value == isPlayAll) return;
    this.isPlayAll.value = isPlayAll;
    GStorage.setting.put(SettingBoxKey.enablePlayAll, isPlayAll);
  }
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
}
