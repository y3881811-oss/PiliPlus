import 'package:PiliPlus/common/widgets/scaffold/simple_scaffold.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/common/widgets/view_sliver_safe_area.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/models/common/setting_type.dart';
import 'package:PiliPlus/pages/setting/models/model.dart';
import 'package:material_ui/material_ui.dart';

class CommonSetting extends StatefulWidget {
  const CommonSetting({
    super.key,
    required this.settingType,
    this.showAppBar = true,
  });

  final bool showAppBar;
  final SettingType settingType;

  @override
  State<CommonSetting> createState() => _CommonSettingState();
}

class _CommonSettingState extends State<CommonSetting> {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  late EdgeInsets padding;
  late List<SettingsModel> settings;

  void _initSetting() {
=======
  late List<SettingsModel> settings;

  void _initSettings() {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  late List<SettingsModel> settings;

  void _initSettings() {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  late List<SettingsModel> settings;

  void _initSettings() {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    settings = widget.settingType.settings;
  }

  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    _initSetting();
=======
    _initSettings();
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    _initSettings();
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    _initSettings();
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  @override
  void didUpdateWidget(CommonSetting oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.settingType != oldWidget.settingType) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      _initSetting();
=======
      _initSettings();
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      _initSettings();
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      _initSettings();
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    }
  }

  @override
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  void didChangeDependencies() {
    super.didChangeDependencies();
    padding = MediaQuery.viewPaddingOf(context);
  }

  @override
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget build(BuildContext context) {
    final showAppBar = widget.showAppBar;
    return SimpleScaffold(
      appBar: showAppBar ? AppBar(title: Text(widget.settingType.title)) : null,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      body: ListView.builder(
        key: ValueKey(widget.settingType),
        padding: EdgeInsets.only(
          left: showAppBar ? padding.left : 0,
          right: showAppBar ? padding.right : 0,
          bottom: padding.bottom + 100,
        ),
        itemCount: settings.length,
        itemBuilder: (context, index) => settings[index].widget,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      body: CustomScrollView(
        key: ValueKey(widget.settingType),
        slivers: [
          ViewSliverSafeArea.bottom(
            left: showAppBar,
            right: showAppBar,
            sliver: SliverList.builder(
              itemCount: settings.length,
              itemBuilder: (context, index) => settings[index].widget,
            ),
          ),
        ],
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      ),
    );
  }
}
