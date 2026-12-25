<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'dart:async';
=======
// ignore_for_file: library_private_types_in_public_api

import 'dart:async' show FutureOr;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
// ignore_for_file: library_private_types_in_public_api

import 'dart:async' show FutureOr;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
// ignore_for_file: library_private_types_in_public_api

import 'dart:async' show FutureOr;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

import 'package:PiliPlus/common/widgets/avatars.dart';
import 'package:PiliPlus/common/widgets/badge.dart';
import 'package:PiliPlus/common/widgets/dialog/report.dart';
import 'package:PiliPlus/common/widgets/image/network_img_layer.dart';
import 'package:PiliPlus/http/dynamics.dart';
import 'package:PiliPlus/http/loading_state.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/models/common/badge_type.dart';
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/models/common/image_preview_type.dart';
import 'package:PiliPlus/models/dynamics/vote_model.dart';
import 'package:PiliPlus/models_new/followee_votes/vote.dart';
import 'package:PiliPlus/pages/dynamics/widgets/vote_decoration.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/pages/dynamics/widgets/vote_layout.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/pages/dynamics/widgets/vote_layout.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/pages/dynamics/widgets/vote_layout.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/date_utils.dart';
import 'package:PiliPlus/utils/grid.dart';
import 'package:PiliPlus/utils/num_utils.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:collection/collection.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
class VotePanel extends StatefulWidget {
  final VoteInfo voteInfo;
  final FutureOr<LoadingState<VoteInfo>> Function(Set<int>, bool) onVote;

  const VotePanel({
    super.key,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
typedef OnVote = FutureOr<LoadingState<VoteInfo>> Function(Set<int>, bool);

class _VotePanel extends StatefulWidget {
  const _VotePanel({
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required this.voteInfo,
    required this.onVote,
  });

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  @override
  State<VotePanel> createState() => _VotePanelState();
}

class _VotePanelState extends State<VotePanel> {
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  final VoteInfo voteInfo;
  final OnVote onVote;

  @override
  State<_VotePanel> createState() => _VotePanelState();
}

class _VotePanelState extends State<_VotePanel> {
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late bool anonymous = false;

  late VoteInfo _voteInfo;
  late final RxList<int> groupValue =
      (_voteInfo.myVotes?.toList() ?? <int>[]).obs;
  late var _percentage = _cnt2Percentage(_voteInfo.options);
  late bool _enabled =
      groupValue.isEmpty &&
      _voteInfo.endTime! * 1000 > DateTime.now().millisecondsSinceEpoch;
  late bool _showPercentage = !_enabled;
  late final _maxCnt = _voteInfo.choiceCnt ?? _voteInfo.options.length;
  final isLogin = Accounts.main.isLogin;
  late final followeeVote = Rxn<List<FolloweeVote>>();

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  late ColorScheme colorScheme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colorScheme = ColorScheme.of(context);
  }

<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  @override
  void initState() {
    super.initState();
    _voteInfo = widget.voteInfo;
    if (isLogin) {
      DynamicsHttp.followeeVotes(voteId: _voteInfo.voteId).then((res) {
        if (!mounted) return;
        if (res case Success(:final response)) {
          followeeVote.value = response;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final usePortrait = size.width < 600 || size.shortestSide >= 600;
    final right = [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            _enabled
                ? '投票选项'
                : groupValue.isEmpty
                ? '已结束'
                : '已完成',
          ),
          if (_enabled) Obx(() => Text('${groupValue.length} / $_maxCnt')),
        ],
      ),
      Flexible(
        child: Padding(
          padding: const .symmetric(vertical: 8),
          child: _voteInfo.type == 1
              ? GridView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: _voteInfo.options.length,
                  gridDelegate: SliverGridDelegateWithExtentAndRatio(
                    maxCrossAxisExtent: 100,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: MediaQuery.textScalerOf(context).scale(50),
                  ),
                  itemBuilder: (context, index) =>
                      _buildPicOptions(index, theme.colorScheme),
                )
              : ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: _voteInfo.options.length,
                  itemBuilder: (context, index) => _buildOptions(index),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                ),
        ),
      ),
      if (_enabled) ...[
        _checkBoxes,
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Obx(
            () => OutlinedButton(
              onPressed: groupValue.isNotEmpty
                  ? () async {
                      final res = await widget.onVote(
                        groupValue.toSet(),
                        anonymous,
                      );
                      if (!mounted) return;
                      if (res case Success(:final response)) {
                        _enabled = false;
                        _showPercentage = true;
                        _voteInfo = response;
                        _percentage = _cnt2Percentage(_voteInfo.options);
                        setState(() {});
                      } else {
                        res.toast();
                      }
                    }
                  : null,
              child: const Center(child: Text('投票')),
            ),
          ),
        ),
      ],
    ];
    Widget title = Text(
      _voteInfo.title ?? '',
      style: theme.textTheme.titleMedium,
    );
    if (isLogin) {
      title = Row(
        spacing: 3,
        crossAxisAlignment: .start,
        children: [
          Expanded(child: title),
          Obx(() {
            final list = followeeVote.value;
            if (list != null && list.isNotEmpty) {
              return GestureDetector(
                behavior: .opaque,
                onTap: () {
                  showDialog(
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final title = Row(
      children: [
        if (_voteInfo.face != null && _voteInfo.uid != null)
          Padding(
            padding: const .only(right: 6),
            child: GestureDetector(
              onTap: () => Get.toNamed('/member?mid=${_voteInfo.uid}'),
              child: NetworkImgLayer(
                src: _voteInfo.face,
                width: 26,
                height: 26,
                type: .avatar,
              ),
            ),
          ),
        Expanded(
          child: Text(
            _voteInfo.title ?? '',
            style: const TextStyle(fontSize: 16),
          ),
        ),
        if (isLogin)
          Padding(
            padding: const .only(left: 4),
            child: Obx(() {
              final list = followeeVote.value;
              if (list != null && list.isNotEmpty) {
                return GestureDetector(
                  behavior: .opaque,
                  onTap: () => showDialog(
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                    context: context,
                    builder: (context) {
                      final colorScheme = ColorScheme.of(context);
                      return SimpleDialog(
                        clipBehavior: .hardEdge,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                        title: const Text('关注的人的投票'),
                        contentPadding: const .only(bottom: 12),
                        titlePadding: const .fromLTRB(20, 20, 20, 10),
=======
                        contentPadding: const .only(bottom: 12),
                        titlePadding: const .fromLTRB(20, 20, 20, 10),
                        title: const Text('关注的人的投票'),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                        contentPadding: const .only(bottom: 12),
                        titlePadding: const .fromLTRB(20, 20, 20, 10),
                        title: const Text('关注的人的投票'),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                        contentPadding: const .only(bottom: 12),
                        titlePadding: const .fromLTRB(20, 20, 20, 10),
                        title: const Text('关注的人的投票'),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                        children: list
                            .map(
                              (e) => ListTile(
                                dense: true,
                                onTap: () =>
                                    Get.toNamed('/member?mid=${e.mid}'),
                                leading: NetworkImgLayer(
                                  src: e.face,
                                  width: 40,
                                  height: 40,
                                  type: .avatar,
                                ),
                                title: Text.rich(
                                  style: const TextStyle(fontSize: 13),
                                  TextSpan(
                                    children: [
                                      TextSpan(text: e.name),
                                      TextSpan(
                                        text: ' 投给了',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: colorScheme.outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                subtitle: Text(
                                  style: const TextStyle(fontSize: 13),
                                  e.votes
                                      .map(
                                        (vote) => _voteInfo.options
                                            .firstWhereOrNull(
                                              (e) => e.optIdx == vote,
                                            )
                                            ?.optDesc,
                                      )
                                      .join('、'),
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  );
                },
                child: Row(
                  mainAxisSize: .min,
                  children: [
                    avatars(
                      colorScheme: theme.colorScheme,
                      users: list.take(3),
                    ),
                    Icon(
                      size: 18,
                      color: theme.colorScheme.outline.withValues(alpha: .7),
                      Icons.keyboard_arrow_right,
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      );
    }
    Widget child = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title,
        if (_voteInfo.desc != null)
          Text(
            _voteInfo.desc!,
            style: theme.textTheme.titleSmall!.copyWith(
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.8),
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Wrap(
            spacing: 10,
            runSpacing: 5,
            children: [
              Text(
                '至 ${DateFormatUtils.format(_voteInfo.endTime, format: DateFormatUtils.longFormatDs)}',
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: NumUtils.numFormat(_voteInfo.joinNum),
                      style: TextStyle(color: theme.colorScheme.primary),
                    ),
                    const TextSpan(text: '人参与'),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (usePortrait) ...right,
      ],
    );
    if (!usePortrait) {
      child = Row(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: child),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: right,
            ),
          ),
        ],
      );
    }
    return child;
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  ),
                  child: Row(
                    mainAxisSize: .min,
                    children: [
                      avatars(
                        colorScheme: colorScheme,
                        users: list.take(3),
                      ),
                      Icon(
                        size: 18,
                        color: colorScheme.outline.withValues(alpha: .7),
                        Icons.keyboard_arrow_right,
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            }),
          ),
      ],
    );

    return VoteLayout(
      left: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        children: [
          title,
          if (_voteInfo.desc != null)
            Text(
              _voteInfo.desc!,
              style: TextStyle(
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.8),
              ),
            ),
          Padding(
            padding: const .symmetric(vertical: 8),
            child: Wrap(
              spacing: 10,
              runSpacing: 5,
              children: [
                Text(
                  '至 ${DateFormatUtils.format(_voteInfo.endTime, format: DateFormatUtils.longFormatDs)}',
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: NumUtils.numFormat(_voteInfo.joinNum),
                        style: TextStyle(color: colorScheme.primary),
                      ),
                      const TextSpan(text: '人参与'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      right: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                _enabled
                    ? '投票选项'
                    : groupValue.isEmpty
                    ? '已结束'
                    : '已完成',
              ),
              if (_enabled) Obx(() => Text('${groupValue.length} / $_maxCnt')),
            ],
          ),
          Flexible(
            child: Padding(
              padding: const .symmetric(vertical: 8),
              child: _voteInfo.type == 1
                  ? GridView.builder(
                      shrinkWrap: true,
                      padding: .zero,
                      itemCount: _voteInfo.options.length,
                      gridDelegate: SliverGridDelegateWithExtentAndRatio(
                        maxCrossAxisExtent: 100,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        mainAxisExtent: 50,
                      ),
                      itemBuilder: (context, index) =>
                          _buildPicOptions(index, colorScheme),
                    )
                  : ListView.separated(
                      shrinkWrap: true,
                      padding: .zero,
                      itemCount: _voteInfo.options.length,
                      itemBuilder: (context, index) => _buildOptions(index),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                    ),
            ),
          ),
          if (_enabled) ...[
            _checkBoxes,
            Padding(
              padding: const .only(top: 8),
              child: Obx(
                () => OutlinedButton(
                  onPressed: groupValue.isNotEmpty
                      ? () async {
                          final res = await widget.onVote(
                            groupValue.toSet(),
                            anonymous,
                          );
                          if (!mounted) return;
                          if (res case Success(:final response)) {
                            _enabled = false;
                            _showPercentage = true;
                            _voteInfo = response;
                            _percentage = _cnt2Percentage(_voteInfo.options);
                            setState(() {});
                          } else {
                            res.toast();
                          }
                        }
                      : null,
                  child: const Center(child: Text('投票')),
                ),
              ),
            ),
          ],
        ],
      ),
    );
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  Widget get _checkBoxes => Row(
    spacing: 16,
    children: [
      CheckBoxText(
        text: '显示比例',
        selected: _showPercentage,
        onChanged: (value) {
          setState(() {
            _showPercentage = value;
          });
        },
      ),
      CheckBoxText(
        text: '匿名',
        selected: anonymous,
        onChanged: (val) => anonymous = val,
      ),
    ],
  );

  Widget _buildPicOptions(int index, ColorScheme colorScheme) {
    void onLongPress() => PageUtils.imageView(
      initialPage: index,
      imgList: _voteInfo.options
          .map((e) => SourceModel(url: e.imgUrl!))
          .toList(),
    );
    return Card(
      shape: const RoundedRectangleBorder(borderRadius: .all(.circular(6))),
      child: Builder(
        builder: (context) {
          final opt = _voteInfo.options[index];
          final selected = groupValue.contains(opt.optIdx);
          return InkWell(
            onTap: !_enabled
                ? null
                : () => _onSelected(context, !selected, opt.optIdx!),
            onLongPress: PlatformUtils.isMobile ? onLongPress : null,
            onSecondaryTap: PlatformUtils.isDesktop ? onLongPress : null,
            borderRadius: const .all(.circular(6)),
            child: Column(
              spacing: 5,
              crossAxisAlignment: .stretch,
              children: [
                Stack(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  clipBehavior: Clip.none,
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: LayoutBuilder(
                        builder: (context, constraints) => NetworkImgLayer(
                          src: opt.imgUrl,
                          width: constraints.maxWidth,
                          height: constraints.maxHeight,
                          borderRadius: const .vertical(top: .circular(6)),
                        ),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  clipBehavior: .none,
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: NetworkImgLayer.adaptive(
                        src: opt.imgUrl,
                        borderRadius: const .vertical(top: .circular(6)),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                      ),
                    ),
                    if (_enabled || selected)
                      Positioned(
                        right: 4,
                        top: 4,
                        width: 20,
                        height: 20,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                            shape: BoxShape.circle,
=======
                            shape: .circle,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                            shape: .circle,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                            shape: .circle,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                            color: selected
                                ? colorScheme.primaryContainer
                                : null,
                            border: selected
                                ? null
                                : Border.all(
                                    color: colorScheme.primaryContainer,
                                  ),
                          ),
                          child: selected
                              ? Icon(
                                  size: 15,
                                  Icons.check_rounded,
                                  color: colorScheme.onPrimaryContainer,
                                )
                              : null,
                        ),
                      ),
                    if (_showPercentage) ...[
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: -1,
                        child: LinearProgressIndicator(
                          // ignore: deprecated_member_use
                          year2023: true,
                          value: _percentage[index],
                        ),
                      ),
                      PBadge(
                        right: 6,
                        bottom: 8,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                        type: PBadgeType.primary,
                        padding: const EdgeInsets.symmetric(
=======
                        type: .primary,
                        padding: const .symmetric(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
                        type: .primary,
                        padding: const .symmetric(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
                        type: .primary,
                        padding: const .symmetric(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                          horizontal: 3,
                          vertical: 1,
                        ),
                        text:
                            '${(_percentage[index] * 100).toStringAsFixed(0)}%',
                      ),
                    ],
                  ],
                ),
                Padding(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    opt.optDesc!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  padding: const .symmetric(horizontal: 5),
                  child: Text(
                    opt.optDesc!,
                    maxLines: 2,
                    overflow: .ellipsis,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOptions(int index) {
    return Builder(
      builder: (context) {
        final opt = _voteInfo.options[index];
        final selected = groupValue.contains(opt.optIdx);
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        return PercentageChip(
=======
        return _PercentageChip(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        return _PercentageChip(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        return _PercentageChip(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          label: opt.optDesc!,
          percentage: _showPercentage ? _percentage[index] : null,
          selected: selected,
          onSelected: !_enabled
              ? null
              : () => _onSelected(context, !selected, opt.optIdx!),
        );
      },
    );
  }

  void _onSelected(BuildContext itemCtx, bool value, int optidx) {
    final bool isMax = groupValue.length >= _maxCnt;
    if (isMax && value && !groupValue.contains(optidx)) {
      groupValue
        ..removeAt(0)
        ..add(optidx);
      setState(() {});
      return;
    }

    if (value) {
      groupValue.add(optidx);
    } else {
      groupValue.remove(optidx);
    }
    (itemCtx as Element).markNeedsBuild();
  }

  static List<double> _cnt2Percentage(List<Option> options) {
    final total = options.fold(0, (sum, opt) => sum + opt.cnt);
    return total == 0
        ? List<double>.filled(options.length, 0)
        : options.map((i) => i.cnt / total).toList(growable: false);
  }
}

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
class PercentageChip extends StatelessWidget {
=======
class _PercentageChip extends StatelessWidget {
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
class _PercentageChip extends StatelessWidget {
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
class _PercentageChip extends StatelessWidget {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  final String label;
  final double? percentage;
  final bool selected;
  final VoidCallback? onSelected;

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  const PercentageChip({
    super.key,
=======
  const _PercentageChip({
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  const _PercentageChip({
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  const _PercentageChip({
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required this.label,
    required this.selected,
    required this.onSelected,
    this.percentage,
  });

  static final EdgeInsets _padding = PlatformUtils.isMobile
      ? const .symmetric(horizontal: 12, vertical: 10)
      : const .symmetric(horizontal: 12, vertical: 8);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    return Tooltip(
      message: label,
      child: Material(
        borderRadius: const .all(.circular(8)),
        color: selected ? colorScheme.secondaryContainer : null,
        child: InkWell(
          onTap: onSelected,
          borderRadius: const .all(.circular(8)),
          child: Container(
            padding: _padding,
            decoration: VoteDecoration(
              borderRadius: const .all(.circular(8)),
              border: .all(color: colorScheme.outlineVariant),
              percentage: percentage ?? 0,
              color: selected
                  ? colorScheme.inversePrimary
                  : colorScheme.outlineVariant,
            ),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Row(
                    spacing: 4,
                    mainAxisSize: .min,
                    children: [
                      Flexible(
                        child: Text(label, maxLines: 1, overflow: .ellipsis),
                      ),
                      if (selected)
                        Icon(
                          Icons.check_circle,
                          size: 12,
                          color: colorScheme.onPrimaryContainer,
                        ),
                    ],
                  ),
                ),
                if (percentage != null)
                  Text('${(percentage! * 100).toStringAsFixed(0)}%'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> showVoteDialog(
  BuildContext context,
  int voteId, {
  int? dynamicId,
}) async {
  final voteInfo = await DynamicsHttp.voteInfo(voteId);
  if (context.mounted) {
    if (voteInfo case Success(:final response)) {
      showDialog(
        context: context,
        builder: (context) => Dialog(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          constraints: const BoxConstraints(minWidth: 280, maxWidth: 625),
          child: Padding(
            padding: const .all(24),
            child: VotePanel(
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          constraints: const BoxConstraints(),
          child: Padding(
            padding: const .all(24),
            child: _VotePanel(
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              voteInfo: response,
              onVote: (votes, anonymous) => DynamicsHttp.doVote(
                voteId: voteId,
                votes: votes.toList(),
                anonymous: anonymous,
                dynamicId: dynamicId,
              ),
            ),
          ),
        ),
      );
    } else {
      voteInfo.toast();
    }
  }
}
