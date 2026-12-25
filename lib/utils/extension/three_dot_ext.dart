import 'package:PiliPlus/common/widgets/dialog/dialog.dart';
import 'package:PiliPlus/grpc/bilibili/app/im/v1.pb.dart'
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    show ThreeDotItem, ThreeDotItemType, IMSettingType;
import 'package:PiliPlus/pages/common/common_whisper_controller.dart';
import 'package:PiliPlus/pages/contact/view.dart';
import 'package:PiliPlus/pages/whisper_settings/view.dart';
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    show ThreeDotItem, ThreeDotItemType;
import 'package:PiliPlus/pages/common/common_whisper_controller.dart';
import 'package:PiliPlus/pages/contact/view.dart';
import 'package:PiliPlus/pages/whisper_settings/view.dart';
import 'package:PiliPlus/utils/parse_string.dart';
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:material_ui/material_ui.dart';

extension ThreeDotItemTypeExt on ThreeDotItemType {
  Icon get icon => switch (this) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    ThreeDotItemType.THREE_DOT_ITEM_TYPE_MSG_SETTING => const Icon(
      Icons.settings,
      size: 20,
    ),
    ThreeDotItemType.THREE_DOT_ITEM_TYPE_READ_ALL => const Icon(
      Icons.cleaning_services,
      size: 20,
    ),
    ThreeDotItemType.THREE_DOT_ITEM_TYPE_CLEAR_LIST => const Icon(
      Icons.delete_forever_outlined,
      size: 20,
    ),
    ThreeDotItemType.THREE_DOT_ITEM_TYPE_UP_HELPER => const Icon(
      Icons.live_tv,
      size: 20,
    ),
    ThreeDotItemType.THREE_DOT_ITEM_TYPE_CONTACTS => const Icon(
      Icons.account_box_outlined,
      size: 20,
    ),
    ThreeDotItemType.THREE_DOT_ITEM_TYPE_FANS_GROUP_HELPER => const Icon(
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    .THREE_DOT_ITEM_TYPE_MSG_SETTING => const Icon(
      Icons.settings,
      size: 20,
    ),
    .THREE_DOT_ITEM_TYPE_READ_ALL => const Icon(
      Icons.cleaning_services,
      size: 20,
    ),
    .THREE_DOT_ITEM_TYPE_CLEAR_LIST => const Icon(
      Icons.delete_forever_outlined,
      size: 20,
    ),
    .THREE_DOT_ITEM_TYPE_UP_HELPER => const Icon(
      Icons.live_tv,
      size: 20,
    ),
    .THREE_DOT_ITEM_TYPE_CONTACTS => const Icon(
      Icons.account_box_outlined,
      size: 20,
    ),
    .THREE_DOT_ITEM_TYPE_FANS_GROUP_HELPER => const Icon(
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      Icons.notifications_none,
      size: 20,
    ),
    _ => const Icon(MdiIcons.circleMedium, size: 20),
  };

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
  static final _talckIdRegex = RegExp(r'/(\d{3,})');

>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  static final _talckIdRegex = RegExp(r'/(\d{3,})');

>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  static final _talckIdRegex = RegExp(r'/(\d{3,})');

>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  void action({
    required BuildContext context,
    required CommonWhisperController controller,
    required ThreeDotItem item,
  }) {
    switch (this) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      case ThreeDotItemType.THREE_DOT_ITEM_TYPE_READ_ALL:
=======
      case .THREE_DOT_ITEM_TYPE_READ_ALL:
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      case .THREE_DOT_ITEM_TYPE_READ_ALL:
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      case .THREE_DOT_ITEM_TYPE_READ_ALL:
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        showConfirmDialog(
          context: context,
          title: const Text('一键已读'),
          content: const Text('是否清除全部新消息提醒？'),
          onConfirm: controller.onClearUnread,
        );
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      case ThreeDotItemType.THREE_DOT_ITEM_TYPE_CLEAR_LIST:
=======
      case .THREE_DOT_ITEM_TYPE_CLEAR_LIST:
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      case .THREE_DOT_ITEM_TYPE_CLEAR_LIST:
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      case .THREE_DOT_ITEM_TYPE_CLEAR_LIST:
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        showConfirmDialog(
          context: context,
          title: const Text('清空列表'),
          content: const Text('清空后所有消息将被删除，无法恢复'),
          onConfirm: controller.onDeleteList,
        );
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      case ThreeDotItemType.THREE_DOT_ITEM_TYPE_MSG_SETTING:
        Get.to(
          const WhisperSettingsPage(
            imSettingType: IMSettingType.SETTING_TYPE_NEED_ALL,
          ),
        );
      case ThreeDotItemType.THREE_DOT_ITEM_TYPE_UP_HELPER:
        dynamic talkerId = RegExp(r'/(\d{3,})').firstMatch(item.url)?.group(1);
        if (talkerId != null) {
          talkerId = int.parse(talkerId);
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      case .THREE_DOT_ITEM_TYPE_MSG_SETTING:
        Get.to(
          const WhisperSettingsPage(imSettingType: .SETTING_TYPE_NEED_ALL),
        );
      case .THREE_DOT_ITEM_TYPE_UP_HELPER:
        // https://message.bilibili.com/h5/app/system-message#
        if (item.title == '系统通知') {
          Get.toNamed('/sysMsg');
          return;
        }
        final talkerId = parseIntOrNull(
          _talckIdRegex.firstMatch(item.url)?.group(1),
        );
        if (talkerId != null) {
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          Get.toNamed(
            '/whisperDetail',
            arguments: {
              'talkerId': talkerId,
              'name': item.title,
              'face': switch (talkerId) {
                844424930131966 => 'https://message.biliimg.com/bfs/im/489a63efadfb202366c2f88853d2217b5ddc7a13.png',
                844424930131964 => 'https://i0.hdslb.com/bfs/im_new/58eda511672db078466e7ab8db22a95c1503684976.png',
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
                844424930131957 => 'https://i0.hdslb.com/bfs/activity-plat/static/10613/11875/12044/20260819/d41d8cd98f00b204e9800998ecf8427e/4kiw9YJhz4.png',
                844424930131965 => 'https://i0.hdslb.com/bfs/activity-plat/static/10613/11875/12044/20260819/d41d8cd98f00b204e9800998ecf8427e/g7wFd6w0FL.png',
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                844424930131957 => 'https://i0.hdslb.com/bfs/activity-plat/static/10613/11875/12044/20260819/d41d8cd98f00b204e9800998ecf8427e/4kiw9YJhz4.png',
                844424930131965 => 'https://i0.hdslb.com/bfs/activity-plat/static/10613/11875/12044/20260819/d41d8cd98f00b204e9800998ecf8427e/g7wFd6w0FL.png',
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                844424930131957 => 'https://i0.hdslb.com/bfs/activity-plat/static/10613/11875/12044/20260819/d41d8cd98f00b204e9800998ecf8427e/4kiw9YJhz4.png',
                844424930131965 => 'https://i0.hdslb.com/bfs/activity-plat/static/10613/11875/12044/20260819/d41d8cd98f00b204e9800998ecf8427e/g7wFd6w0FL.png',
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                _ => item.icon,
              },
            },
          );
        }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      case ThreeDotItemType.THREE_DOT_ITEM_TYPE_CONTACTS:
=======
      case .THREE_DOT_ITEM_TYPE_CONTACTS:
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      case .THREE_DOT_ITEM_TYPE_CONTACTS:
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      case .THREE_DOT_ITEM_TYPE_CONTACTS:
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        Get.to(const ContactPage(isFromSelect: false));
      default:
        SmartDialog.showToast('TODO: $name');
    }
  }
}
