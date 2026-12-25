import 'dart:io' show File;

import 'package:PiliPlus/common/widgets/dialog/simple_dialog_option.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/common/widgets/loading_widget/loading_widget.dart';
import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
import 'package:PiliPlus/common/widgets/view_insets_safe_area.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/http/fav.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/http/msg.dart';
import 'package:PiliPlus/utils/bili_utils.dart';
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/extension/file_ext.dart';
import 'package:PiliPlus/utils/extension/theme_ext.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:easy_debounce/easy_throttle.dart';
import 'package:flutter/services.dart' show LengthLimitingTextInputFormatter;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class CreateFavPage extends StatefulWidget {
  const CreateFavPage({super.key});

  @override
  State<CreateFavPage> createState() => _CreateFavPageState();
}

class _CreateFavPageState extends State<CreateFavPage> {
  dynamic _mediaId;
  late final TextEditingController _titleController;
  late final TextEditingController _introController;
  String? _cover;
<<<<<<< HEAD
<<<<<<< HEAD
  bool _isPublic = true;
  late final _imagePicker = ImagePicker();
  String? _errMsg;
  int? _attr;
  late ThemeData theme;
=======
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  bool _isPublic = false;
  late final _imagePicker = ImagePicker();
  String? _errMsg;

  late ColorScheme colorScheme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colorScheme = ColorScheme.of(context);
  }
<<<<<<< HEAD
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _introController = TextEditingController();
    _mediaId = Get.parameters['mediaId'];
    if (_mediaId != null) {
      _getFolderInfo();
    }
  }

<<<<<<< HEAD
<<<<<<< HEAD
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    theme = Theme.of(context);
  }

=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  void _getFolderInfo() {
    _errMsg = null;
    FavHttp.favFolderInfo(mediaId: _mediaId).then((res) {
      if (res case Success(:final response)) {
        _titleController.text = response.title;
        _introController.text = response.intro ?? '';
        _isPublic = BiliUtils.isPublicFav(response.attr);
        _cover = response.cover;
<<<<<<< HEAD
<<<<<<< HEAD
        _attr = response.attr;
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      } else {
        _errMsg = res.toString();
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _introController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SimpleScaffold(
      appBar: AppBar(
<<<<<<< HEAD
<<<<<<< HEAD
        title: Text(_mediaId != null ? '编辑' : '创建'),
=======
        title: _mediaId != null ? const Text('编辑') : const Text('创建'),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        title: _mediaId != null ? const Text('编辑') : const Text('创建'),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        actions: [
          TextButton(
            onPressed: () {
              if (_titleController.text.isEmpty) {
                SmartDialog.showToast('名称不能为空');
                return;
              }
              FavHttp.addOrEditFolder(
                isAdd: _mediaId == null,
                mediaId: _mediaId,
                title: _titleController.text,
                privacy: _isPublic ? 0 : 1,
                cover: _cover ?? '',
                intro: _introController.text,
              ).then((res) {
                if (res case Success(:final response)) {
                  SmartDialog.showToast('${_mediaId != null ? '编辑' : '创建'}成功');
                  if (mounted) {
                    Get.back(result: response);
                  }
                } else {
                  res.toast();
                }
              });
            },
            child: const Text('完成'),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: _mediaId != null
          ? _titleController.text.isNotEmpty
                ? _buildBody()
                : _errMsg?.isNotEmpty == true
                ? scrollErrorWidget(errMsg: _errMsg, onReload: _getFolderInfo)
                : m3eLoading
          : _buildBody(),
    );
  }

  Future<void> _pickImg(BuildContext context) async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 100,
        requestFullMetadata: false,
      );
      if (pickedFile != null && mounted) {
        String imgPath = pickedFile.path;
        if (PlatformUtils.isMobile) {
          final croppedFile = await ImageCropper.platform.cropImage(
            sourcePath: imgPath,
            uiSettings: [
              AndroidUiSettings(
                toolbarTitle: '裁剪',
<<<<<<< HEAD
<<<<<<< HEAD
                toolbarColor: theme.colorScheme.secondaryContainer,
                toolbarWidgetColor: theme.colorScheme.onSecondaryContainer,
                statusBarLight: theme.isLight,
=======
                toolbarColor: colorScheme.secondaryContainer,
                toolbarWidgetColor: colorScheme.onSecondaryContainer,
                statusBarLight: colorScheme.isLight,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                toolbarColor: colorScheme.secondaryContainer,
                toolbarWidgetColor: colorScheme.onSecondaryContainer,
                statusBarLight: colorScheme.isLight,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                aspectRatioPresets: [CropAspectRatioPreset.ratio16x9],
                lockAspectRatio: true,
                hideBottomControls: true,
                initAspectRatio: CropAspectRatioPreset.ratio16x9,
              ),
              IOSUiSettings(
                title: '裁剪',
                // aspectRatioPresets: [CropAspectRatioPreset.ratio16x9],
                // aspectRatioLockEnabled: false,
                // resetAspectRatioEnabled: false,
                // aspectRatioPickerButtonHidden: true,
              ),
            ],
          );
          if (croppedFile != null) {
            File(imgPath).tryDel();
            imgPath = croppedFile.path;
          }
        }
        MsgHttp.uploadImage(
          path: imgPath,
          bucket: 'medialist',
          dir: 'cover',
        ).then((res) {
          if (context.mounted) {
            if (res case Success(:final response)) {
              _cover = response['location'];
<<<<<<< HEAD
<<<<<<< HEAD
              (context as Element).markNeedsBuild();
=======
              context.refresh();
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              context.refresh();
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            } else {
              res.toast();
            }
          }
          if (PlatformUtils.isMobile) {
            File(imgPath).tryDel();
          }
        });
      }
    } catch (e) {
      SmartDialog.showToast(e.toString());
    }
  }

  final leadingStyle = const TextStyle(fontSize: 14);

  void _onEditCover(BuildContext context) {
    if (_cover?.isNotEmpty == true) {
      showDialog(
        context: context,
        builder: (_) => SimpleDialog(
<<<<<<< HEAD
<<<<<<< HEAD
          clipBehavior: Clip.hardEdge,
=======
          clipBehavior: .hardEdge,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          clipBehavior: .hardEdge,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          contentPadding: const .symmetric(vertical: 12),
          children: [
            DialogOption(
              onPressed: () {
                Get.back();
                _pickImg(context);
              },
<<<<<<< HEAD
<<<<<<< HEAD
              child: const Text(
                '替换封面',
                style: TextStyle(fontSize: 14),
              ),
=======
              child: const Text('替换封面'),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              child: const Text('替换封面'),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            ),
            DialogOption(
              onPressed: () {
                Get.back();
                _cover = null;
<<<<<<< HEAD
<<<<<<< HEAD
                (context as Element).markNeedsBuild();
              },
              child: const Text(
                '移除封面',
                style: TextStyle(fontSize: 14),
              ),
=======
                context.refresh();
              },
              child: const Text('移除封面'),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                context.refresh();
              },
              child: const Text('移除封面'),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            ),
          ],
        ),
      );
    } else {
      _pickImg(context);
    }
  }

<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildBody() => ViewInsetsSafeArea(
    child: SingleChildScrollView(
<<<<<<< HEAD
      padding: .only(bottom: MediaQuery.viewPaddingOf(context).bottom + 25),
      child: Column(
        spacing: 12,
        children: [
          if (_attr == null || !BiliUtils.isDefaultFav(_attr!))
            Builder(
              builder: (context) {
                return ListTile(
                  visualDensity: .standard,
                  tileColor: theme.colorScheme.onInverseSurface,
                  onTap: () {
                    EasyThrottle.throttle(
                      'imagePicker',
                      const Duration(milliseconds: 500),
                      () => _onEditCover(context),
                    );
                  },
                  leading: Text('封面', style: leadingStyle),
                  trailing: Row(
                    spacing: 10,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_cover?.isNotEmpty == true)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
=======
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _buildBody() {
    return ViewInsetsSafeArea(
      child: SingleChildScrollView(
        child: ViewSafeArea.bottom(
          minBottom: 25,
          child: Column(
            spacing: 12,
            children: [
              Builder(
                builder: (context) => ListTile(
                  visualDensity: .standard,
                  tileColor: colorScheme.onInverseSurface,
                  onTap: () => EasyThrottle.throttle(
                    'imagePicker',
                    const Duration(milliseconds: 500),
                    () => _onEditCover(context),
                  ),
                  leading: Text('封面', style: leadingStyle),
                  trailing: Row(
                    spacing: 10,
                    mainAxisSize: .min,
                    children: [
                      if (_cover?.isNotEmpty == true)
                        Padding(
                          padding: const .symmetric(vertical: 5),
<<<<<<< HEAD
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                          child: NetworkImgLayer(
                            src: _cover,
                            height: 55,
                            width: 88,
<<<<<<< HEAD
<<<<<<< HEAD
                            borderRadius: const BorderRadius.all(
                              Radius.circular(6),
                            ),
=======
                            borderRadius: const .all(.circular(6)),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                            borderRadius: const .all(.circular(6)),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                          ),
                        ),
                      Icon(
                        Icons.keyboard_arrow_right,
<<<<<<< HEAD
<<<<<<< HEAD
                        color: theme.colorScheme.outline,
                      ),
                    ],
                  ),
                );
              },
            ),
          ListTile(
            tileColor: theme.colorScheme.onInverseSurface,
            title: Row(
              children: [
                SizedBox(
                  width: 55,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '*',
                          style: TextStyle(
                            fontSize: 14,
                            color: theme.colorScheme.error,
                          ),
                        ),
                        const TextSpan(
                          text: '名称',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: TextField(
                    autofocus: true,
                    readOnly: _attr != null && BiliUtils.isDefaultFav(_attr!),
                    controller: _titleController,
                    style: TextStyle(
                      fontSize: 14,
                      color: _attr != null && BiliUtils.isDefaultFav(_attr!)
                          ? theme.colorScheme.outline
                          : null,
                    ),
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(20),
                    ],
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: '名称',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: theme.colorScheme.outline,
                      ),
                      border: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                        gapPadding: 0,
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_attr == null || !BiliUtils.isDefaultFav(_attr!))
            ListTile(
              tileColor: theme.colorScheme.onInverseSurface,
              title: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 55,
                    child: Text(
                      '简介',
                      style: TextStyle(
                        fontSize: 14,
                        color: theme.colorScheme.onSurfaceVariant,
=======
      child: ViewSafeArea.bottom(
        minBottom: 25,
        child: Column(
          spacing: 12,
          children: [
            if (_attr == null || !BiliUtils.isDefaultFav(_attr!))
              Builder(
                builder: (context) {
                  return ListTile(
                    visualDensity: .standard,
                    tileColor: theme.colorScheme.onInverseSurface,
                    onTap: () {
                      EasyThrottle.throttle(
                        'imagePicker',
                        const Duration(milliseconds: 500),
                        () => _onEditCover(context),
                      );
                    },
                    leading: Text('封面', style: leadingStyle),
                    trailing: Row(
                      spacing: 10,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_cover?.isNotEmpty == true)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: NetworkImgLayer(
                              src: _cover,
                              height: 55,
                              width: 88,
                              borderRadius: const BorderRadius.all(
                                Radius.circular(6),
                              ),
                            ),
                          ),
                        Icon(
                          Icons.keyboard_arrow_right,
                          color: theme.colorScheme.outline,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ListTile(
              tileColor: theme.colorScheme.onInverseSurface,
              title: Row(
                children: [
                  SizedBox(
                    width: 55,
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '*',
                            style: TextStyle(
                              fontSize: 14,
                              color: theme.colorScheme.error,
                            ),
                          ),
                          const TextSpan(
                            text: '名称',
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextField(
<<<<<<< HEAD
                      minLines: 6,
                      maxLines: 6,
                      controller: _introController,
                      style: const TextStyle(fontSize: 14),
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(200),
                      ],
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: '可填写简介',
=======
                      autofocus: true,
                      readOnly: _attr != null && BiliUtils.isDefaultFav(_attr!),
                      controller: _titleController,
                      style: TextStyle(
                        fontSize: 14,
                        color: _attr != null && BiliUtils.isDefaultFav(_attr!)
                            ? theme.colorScheme.outline
                            : null,
                      ),
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(20),
                      ],
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: '名称',
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
                        hintStyle: TextStyle(
                          fontSize: 14,
                          color: theme.colorScheme.outline,
                        ),
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                          gapPadding: 0,
                        ),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
<<<<<<< HEAD
          Builder(
            builder: (context) {
              void onTap() {
                _isPublic = !_isPublic;
                (context as Element).markNeedsBuild();
              }

              return ListTile(
                onTap: onTap,
                tileColor: theme.colorScheme.onInverseSurface,
                leading: Text(
                  '公开',
                  style: leadingStyle,
                ),
                trailing: Transform.scale(
                  alignment: Alignment.centerRight,
                  scale: 0.8,
                  child: Switch(
                    value: _isPublic,
                    onChanged: (value) => onTap(),
                  ),
                ),
              );
            },
          ),
        ],
=======
            if (_attr == null || !BiliUtils.isDefaultFav(_attr!))
              ListTile(
                tileColor: theme.colorScheme.onInverseSurface,
                title: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
=======
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                        color: colorScheme.outline,
                      ),
                    ],
                  ),
                ),
              ),
              ListTile(
                tileColor: colorScheme.onInverseSurface,
                title: Row(
                  children: [
                    SizedBox(
                      width: 55,
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '*',
                              style: TextStyle(
                                fontSize: 14,
                                color: colorScheme.error,
                              ),
                            ),
                            const TextSpan(
                              text: '名称',
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        autofocus: true,
                        controller: _titleController,
                        style: const TextStyle(fontSize: 14),
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(20),
                        ],
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: '名称',
                          hintStyle: TextStyle(
                            fontSize: 14,
                            color: colorScheme.outline,
                          ),
                          border: const OutlineInputBorder(
                            borderSide: .none,
                            gapPadding: 0,
                          ),
                          contentPadding: .zero,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                tileColor: colorScheme.onInverseSurface,
                title: Row(
                  crossAxisAlignment: .start,
<<<<<<< HEAD
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  children: [
                    SizedBox(
                      width: 55,
                      child: Text(
                        '简介',
                        style: TextStyle(
                          fontSize: 14,
<<<<<<< HEAD
<<<<<<< HEAD
                          color: theme.colorScheme.onSurfaceVariant,
=======
                          color: colorScheme.onSurfaceVariant,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                          color: colorScheme.onSurfaceVariant,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        minLines: 6,
                        maxLines: 6,
                        controller: _introController,
                        style: const TextStyle(fontSize: 14),
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(200),
                        ],
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: '可填写简介',
                          hintStyle: TextStyle(
                            fontSize: 14,
<<<<<<< HEAD
<<<<<<< HEAD
                            color: theme.colorScheme.outline,
=======
                            color: colorScheme.outline,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                            color: colorScheme.outline,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                          ),
                          border: const OutlineInputBorder(
                            borderSide: BorderSide.none,
                            gapPadding: 0,
                          ),
<<<<<<< HEAD
<<<<<<< HEAD
                          contentPadding: EdgeInsets.zero,
=======
                          contentPadding: .zero,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                          contentPadding: .zero,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                        ),
                      ),
                    ),
                  ],
                ),
              ),
<<<<<<< HEAD
<<<<<<< HEAD
            Builder(
              builder: (context) {
                void onTap() {
                  _isPublic = !_isPublic;
                  (context as Element).markNeedsBuild();
                }

                return ListTile(
                  onTap: onTap,
                  tileColor: theme.colorScheme.onInverseSurface,
                  leading: Text(
                    '公开',
                    style: leadingStyle,
                  ),
                  trailing: Transform.scale(
                    alignment: Alignment.centerRight,
                    scale: 0.8,
                    child: Switch(
                      value: _isPublic,
                      onChanged: (value) => onTap(),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
      ),
    ),
  );
=======
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              Builder(
                builder: (context) {
                  void onTap([_]) {
                    _isPublic = !_isPublic;
                    context.refresh();
                  }

                  return ListTile(
                    onTap: onTap,
                    tileColor: colorScheme.onInverseSurface,
                    leading: Text(
                      '公开',
                      style: leadingStyle,
                    ),
                    trailing: Transform.scale(
                      alignment: .centerRight,
                      scale: 0.8,
                      child: Switch(
                        value: _isPublic,
                        onChanged: onTap,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
<<<<<<< HEAD
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
}
