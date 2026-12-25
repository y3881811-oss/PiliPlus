<<<<<<< HEAD
import 'dart:async';

import 'package:PiliPlus/models/user/info.dart';
=======
import 'dart:async' show StreamSubscription;

>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/storage_pref.dart';
import 'package:get/get.dart';

class AccountService extends GetxService {
  final RxString face = ''.obs;
  final RxBool isLogin = false.obs;

  @override
  void onInit() {
    super.onInit();
<<<<<<< HEAD
    UserInfoData? userInfo = Pref.userInfoCache;
=======
    final userInfo = Pref.userInfoCache;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    if (userInfo != null) {
      face.value = userInfo.face ?? '';
      isLogin.value = true;
    } else {
      face.value = '';
      isLogin.value = false;
    }
  }
}

mixin AccountMixin on GetLifeCycleBase {
  StreamSubscription<bool>? _listener;

  AccountService get accountService => Get.find<AccountService>();

  void onChangeAccount(bool isLogin);

  @override
  void onInit() {
    super.onInit();
    _listener = accountService.isLogin.listen(onChangeAccount);
  }

  @override
  void onClose() {
    _listener?.cancel();
    _listener = null;
    super.onClose();
  }
}
