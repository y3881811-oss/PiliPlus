import 'package:PiliPlus/common/assets.dart';
import 'package:PiliPlus/common/style.dart';
import 'package:PiliPlus/common/widgets/avatars.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/common/widgets/button/style.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/common/widgets/button/style.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/common/widgets/button/style.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/common/widgets/image_viewer/hero.dart';
import 'package:PiliPlus/common/widgets/pendant_avatar.dart';
import 'package:PiliPlus/common/widgets/scroll_physics.dart'
    show tabBarScrollPhysics;
import 'package:PiliPlus/common/widgets/selection_text.dart';
import 'package:PiliPlus/common/widgets/view_safe_area.dart';
import 'package:PiliPlus/http/live.dart';
import 'package:PiliPlus/http/loading_state.dart';
import 'package:PiliPlus/models/common/image_preview_type.dart';
import 'package:PiliPlus/models/common/member/user_info_type.dart';
import 'package:PiliPlus/models/model_owner.dart';
import 'package:PiliPlus/models_new/space/space/card.dart';
import 'package:PiliPlus/models_new/space/space/elec.dart';
import 'package:PiliPlus/models_new/space/space/followings_followed_upper.dart';
import 'package:PiliPlus/models_new/space/space/images.dart';
import 'package:PiliPlus/models_new/space/space/live.dart';
import 'package:PiliPlus/models_new/space/space/pr_info.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
import 'package:PiliPlus/models_new/space/space/space_tag.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/models_new/space/space/space_tag.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/models_new/space/space/space_tag.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/models_new/space/space/top.dart';
import 'package:PiliPlus/pages/fan/view.dart';
import 'package:PiliPlus/pages/follow/view.dart';
import 'package:PiliPlus/pages/follow_type/followed/view.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/pages/member/widget/header_layout_widget.dart';
import 'package:PiliPlus/pages/member/widget/medal_widget.dart';
=======
import 'package:PiliPlus/pages/member/widget/medal_widget.dart';
import 'package:PiliPlus/pages/member/widget/profile_layout.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/pages/member/widget/medal_widget.dart';
import 'package:PiliPlus/pages/member/widget/profile_layout.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/pages/member/widget/medal_widget.dart';
import 'package:PiliPlus/pages/member/widget/profile_layout.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/pages/member_guard/view.dart';
import 'package:PiliPlus/pages/member_upower_rank/view.dart';
import 'package:PiliPlus/utils/accounts.dart';
import 'package:PiliPlus/utils/app_scheme.dart';
import 'package:PiliPlus/utils/bili_colors.dart';
import 'package:PiliPlus/utils/bili_utils.dart';
import 'package:PiliPlus/utils/color_utils.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:PiliPlus/utils/extension/num_ext.dart';
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
import 'package:PiliPlus/utils/extension/context_ext.dart';
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/utils/extension/string_ext.dart';
import 'package:PiliPlus/utils/extension/theme_ext.dart';
import 'package:PiliPlus/utils/image_utils.dart';
import 'package:PiliPlus/utils/num_utils.dart';
import 'package:PiliPlus/utils/page_utils.dart';
import 'package:PiliPlus/utils/platform_utils.dart';
import 'package:PiliPlus/utils/utils.dart';
import 'package:cached_network_image_ce/cached_network_image.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class UserInfoCard extends StatelessWidget {
  const UserInfoCard({
    super.key,
    required this.isOwner,
    required this.card,
    required this.images,
    required this.relation,
    required this.onFollow,
    this.live,
    this.silence,
    required this.headerControllerBuilder,
    required this.showLiveMedalWall,
    required this.charges,
    required this.chargeCount,
    required this.guards,
    required this.guardCount,
    required this.hasMedal,
  });

  final bool isOwner;
  final int relation;
  final SpaceCard card;
  final SpaceImages images;
  final VoidCallback onFollow;
  final Live? live;
  final int? silence;
  final ValueGetter<PageController> headerControllerBuilder;
  final VoidCallback showLiveMedalWall;
  final List<ElecItem>? charges;
  final Object? chargeCount;
  final List<Owner>? guards;
  final Object? guardCount;
  final bool hasMedal;

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final colorScheme = Theme.of(context).colorScheme;
    final isLight = colorScheme.isLight;
    final width = MediaQuery.widthOf(context);
    final isPortrait = width < 600;
    return ViewSafeArea(
      top: !isPortrait,
      child: isPortrait
          ? _buildV(context, colorScheme, isLight, width)
          : _buildH(context, colorScheme, isLight),
    );
  }

=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final colorScheme = ColorScheme.of(context);
    final isLight = colorScheme.isLight;
    final isPortrait = MediaQuery.isPortraitOf(context);

    return ViewSafeArea.horizontal(
      top: !isPortrait,
      child: ProfileLayout(
        header: isPortrait ? _buildHeader(context, colorScheme, isLight) : null,
        avatar: _buildAvatar(colorScheme),
        actions: _buildActions(colorScheme),
        userInfo: Padding(
          padding: const .symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: .start,
            children: _buildUserInfo(context, colorScheme, isLight, isPortrait),
          ),
        ),
        prInfo: card.prInfo?.content?.isNotEmpty == true
            ? buildPrInfo(context, colorScheme, isLight, card.prInfo!)
            : null,
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ColorScheme scheme, bool isLight) {
    final imgUrls = images.collectionTopSimple?.top?.imgUrls;
    return imgUrls != null && imgUrls.isNotEmpty
        ? _buildCollectionHeader(context, scheme, isLight, imgUrls)
        : _buildCommonHeader(
            context,
            isLight,
            (isLight
                    ? images.imgUrl
                    : images.nightImgurl.isNullOrEmpty
                    ? images.imgUrl
                    : images.nightImgurl)
                .http2https,
          );
  }

<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _countWidget({
    required ColorScheme colorScheme,
    required UserInfoType type,
  }) {
    int? count;
    VoidCallback? onTap;
    switch (type) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      case UserInfoType.fan:
=======
      case .fan:
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      case .fan:
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      case .fan:
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        count = card.fans;
        onTap = () => FansPage.toFansPage(
          mid: card.mid,
          name: card.name,
        );
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      case UserInfoType.follow:
=======
      case .follow:
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      case .follow:
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      case .follow:
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        count = card.attention;
        onTap = () => FollowPage.toFollowPage(
          mid: card.mid,
          name: card.name,
        );
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      case UserInfoType.like:
=======
      case .like:
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      case .like:
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      case .like:
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        count = card.likes?.likeNum;
    }
    void onShowCount() => SmartDialog.showToast(
      '${type.title}: $count',
      alignment: const Alignment(0.0, -0.8),
    );
    return GestureDetector(
      behavior: .opaque,
      onTap: onTap,
      onLongPress: PlatformUtils.isMobile ? onShowCount : null,
      onSecondaryTap: PlatformUtils.isDesktop ? onShowCount : null,
      child: Align(
        alignment: type.alignment,
        widthFactor: 1.0,
        child: Column(
          mainAxisSize: .min,
          children: [
            Text(
              NumUtils.numFormat(count),
              style: const TextStyle(fontSize: 14),
            ),
            Text(
              type.title,
              style: TextStyle(
                height: 1.2,
                fontSize: 12,
                color: colorScheme.outline,
              ),
            ),
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  List<Widget> _buildLeft(
=======
  List<Widget> _buildUserInfo(
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  List<Widget> _buildUserInfo(
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  List<Widget> _buildUserInfo(
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    BuildContext context,
    ColorScheme colorScheme,
    bool isLight,
    bool isPortrait,
  ) {
    return [
      _buildName(context, colorScheme),
      if (card.officialVerify?.desc?.isNotEmpty ?? false)
        _buildVerify(colorScheme),
      if (card.sign?.isNotEmpty ?? false) _buildSign(),
      ?_buildChargeAndGuard(colorScheme, isPortrait),
      if (card.followingsFollowedUpper?.items?.isNotEmpty ?? false)
        _buildFollowedUp(colorScheme, card.followingsFollowedUpper!),
      _buildExtraInfo(colorScheme),
      if (silence == 1) _buildBanWidget(colorScheme, isLight),
    ];
  }

  Widget _buildName(BuildContext context, ColorScheme colorScheme) {
    Widget? liveMedal;
    if (card.liveFansWearing?.detailV2 case final detailV2?) {
      Color? nameColor;
      Color? backgroundColor;
      try {
        nameColor = ColourUtils.parseColor(detailV2.medalColorName!);
        backgroundColor = ColourUtils.parseColor(detailV2.medalColor!);
      } catch (e, s) {
        if (kDebugMode) {
          Utils.reportError(e, s);
        }
      }
      try {
        liveMedal = GestureDetector(
          onTap: showLiveMedalWall,
          child: MedalWidget(
            medalName: detailV2.medalName!,
            level: detailV2.level!,
            backgroundColor: backgroundColor ?? colorScheme.secondaryContainer,
            nameColor: nameColor ?? colorScheme.onSecondaryContainer,
          ),
        );
      } catch (e, s) {
        if (kDebugMode) {
          Utils.reportError(e, s);
        }
      }
    }
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return Padding(
      padding: const .only(left: 20, right: 20),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: .center,
        children: [
          GestureDetector(
            onTap: () => Utils.copyText(card.name!),
            child: Text(
              card.name!,
              strutStyle: const StrutStyle(
                height: 1,
                leading: 0,
                fontSize: 17,
                fontWeight: .bold,
              ),
              style: TextStyle(
                height: 1,
                fontSize: 17,
                fontWeight: .bold,
                color: (card.vip?.status ?? -1) > 0 && card.vip?.type == 2
                    ? colorScheme.vipColor
                    : null,
              ),
            ),
          ),
          BiliUtils.levelPicture(
            card.levelInfo!.currentLevel!,
            isSeniorMember: card.levelInfo?.identity == 2,
            height: 11,
          ),
          if (card.vip?.status == 1)
            Container(
              padding: const .symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                borderRadius: Style.mdRadius,
                color: colorScheme.vipColor,
              ),
              child: Text(
                card.vip?.label?.text ?? '大会员',
                strutStyle: const StrutStyle(
                  height: 1,
                  leading: 0,
                  fontSize: 10,
                  fontWeight: .bold,
                ),
                style: const TextStyle(
                  height: 1,
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: .bold,
                ),
              ),
            ),
          // if (card.nameplate?.imageSmall?.isNotEmpty ?? false)
          //   CachedNetworkImage(
          //     imageUrl: ImageUtils.thumbnailUrl(card.nameplate!.imageSmall!),
          //     height: 20,
          //     placeholder: (context, url) {
          //       return const SizedBox.shrink();
          //     },
          //   ),
          ?liveMedal,
        ],
      ),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: .center,
      children: [
        GestureDetector(
          onTap: () => Utils.copyText(card.name!),
          child: Text(
            card.name!,
            strutStyle: const StrutStyle(
              height: 1,
              leading: 0,
              fontSize: 17,
              fontWeight: .bold,
            ),
            style: TextStyle(
              height: 1,
              fontSize: 17,
              fontWeight: .bold,
              color: (card.vip?.status ?? -1) > 0 && card.vip?.type == 2
                  ? colorScheme.vipColor
                  : null,
            ),
          ),
        ),
        BiliUtils.levelPicture(
          card.levelInfo!.currentLevel!,
          isSeniorMember: card.levelInfo?.identity == 2,
          height: 11,
        ),
        if (card.vip?.status == 1)
          Container(
            padding: const .symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              borderRadius: Style.mdRadius,
              color: colorScheme.vipColor,
            ),
            child: Text(
              card.vip?.label?.text ?? '大会员',
              strutStyle: const StrutStyle(
                height: 1,
                leading: 0,
                fontSize: 10,
                fontWeight: .bold,
              ),
              style: const TextStyle(
                height: 1,
                fontSize: 10,
                color: Colors.white,
                fontWeight: .bold,
              ),
            ),
          ),
        // if (card.nameplate?.imageSmall?.isNotEmpty ?? false)
        //   CachedNetworkImage(
        //     imageUrl: ImageUtils.thumbnailUrl(card.nameplate!.imageSmall!),
        //     height: 20,
        //     placeholder: (context, url) {
        //       return const SizedBox.shrink();
        //     },
        //   ),
        ?liveMedal,
      ],
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );
  }

  Widget _buildVerify(ColorScheme colorScheme) {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    return Container(
      margin: const .only(left: 20, top: 8, right: 20),
=======
    Widget child = Container(
      margin: const .only(top: 8),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    Widget child = Container(
      margin: const .only(top: 8),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    Widget child = Container(
      margin: const .only(top: 8),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      padding: const .symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: const .all(.circular(12)),
        color: colorScheme.onInverseSurface,
      ),
      child: Text.rich(
        TextSpan(
          children: [
            if (card.officialVerify?.spliceTitle?.isNotEmpty ?? false) ...[
              WidgetSpan(
                alignment: .middle,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: .circle,
                    color: colorScheme.surface,
                  ),
                  child: card.officialVerify?.type == 0
                      ? const Icon(
                          Icons.offline_bolt,
                          color: BiliColors.yellow,
                          size: 18,
                        )
                      : const Icon(
                          Icons.offline_bolt,
                          color: Colors.lightBlueAccent,
                          size: 18,
                        ),
                ),
              ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              const TextSpan(text: ' '),
=======
              const TextSpan(text: ' ', style: TextStyle(height: 1)),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
              const TextSpan(text: ' ', style: TextStyle(height: 1)),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              const TextSpan(text: ' ', style: TextStyle(height: 1)),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
            ],
            TextSpan(
              text: card.officialVerify!.spliceTitle!,
              style: TextStyle(
                fontSize: 12,
                fontWeight: .bold,
                color: colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  }

  Widget _buildSign() {
    return Padding(
      padding: const .only(left: 20, top: 6, right: 20),
      child: SelectionText(
        card.sign!.trim().replaceAll(RegExp(r'\n{2,}'), '\n'),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return child;
  }

  static final _regex = RegExp(r'\n{2,}');

  Widget _buildSign() {
    return Padding(
      padding: const .only(top: 6),
      child: SelectionText(
        card.sign!.trim().replaceAll(_regex, '\n'),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        style: const TextStyle(fontSize: 14),
      ),
    );
  }

  Widget _buildExtraInfo(ColorScheme colorScheme) {
    final style = TextStyle(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      fontSize: 12,
      height: 1,
      color: colorScheme.outline,
    );
    const strutStyle = StrutStyle(leading: 0, height: 1, fontSize: 12);
    return Padding(
      padding: const .only(left: 20, top: 8, right: 20),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      height: 1,
      fontSize: 12,
      color: colorScheme.outline,
    );
    const strutStyle = StrutStyle(height: 1, leading: 0, fontSize: 12);
    return Padding(
      padding: const .only(top: 8),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        crossAxisAlignment: .center,
        children: [
          GestureDetector(
            onTap: () => Utils.copyText(card.mid.toString()),
            child: Text(
              'UID: ${card.mid}',
              style: style,
              strutStyle: strutStyle,
            ),
          ),
          ...?card.spaceTag?.map(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            (item) {
              final hasUri = item.uri?.isNotEmpty ?? false;
              final child = Text(
                item.title ?? '',
                style: hasUri
                    ? TextStyle(fontSize: 12, color: colorScheme.secondary)
                    : style,
                strutStyle: strutStyle,
              );
              if (hasUri) {
                return GestureDetector(
                  onTap: () => PiliScheme.routePushFromUrl(item.uri!),
                  child: child,
                );
              }
              return child;
            },
          ),
          if (hasMedal)
            Builder(
              builder: (context) {
                final medalName = card.medalName;
                final hasMedalName = medalName != null;
                return GestureDetector(
                  onTap: hasMedalName
                      ? () => Utils.copyText(medalName)
                      : () async {
                          final res = await LiveHttp.liveMedalName(card.mid!);
                          if (res case Success(:final response)) {
                            if (response != null) {
                              card.medalName = response;
                              if (context.mounted) {
                                (context as Element).markNeedsBuild();
                              }
                            }
                          } else {
                            res.toast();
                          }
                        },
                  child: Text(
                    '粉丝勋章${hasMedalName ? ': $medalName' : ''}',
                    style: style,
                    strutStyle: strutStyle,
                  ),
                );
              },
            ),
=======
            (tag) => _buildSpaceTag(colorScheme, tag, style, strutStyle),
          ),
          if (hasMedal) _buildMedal(style, strutStyle),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
            (tag) => _buildSpaceTag(colorScheme, tag, style, strutStyle),
          ),
          if (hasMedal) _buildMedal(style, strutStyle),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
            (tag) => _buildSpaceTag(colorScheme, tag, style, strutStyle),
          ),
          if (hasMedal) _buildMedal(style, strutStyle),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        ],
      ),
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _buildMedal(TextStyle style, StrutStyle strutStyle) {
    return Builder(
      builder: (context) {
        final medalName = card.medalName;
        final hasMedalName = medalName != null;
        return GestureDetector(
          onTap: hasMedalName
              ? () => Utils.copyText(medalName)
              : () async {
                  final res = await LiveHttp.liveMedalName(card.mid!);
                  if (res case Success(:final response)) {
                    if (response != null) {
                      card.medalName = response;
                      // ignore: use_build_context_synchronously
                      context.refresh();
                    }
                  } else {
                    res.toast();
                  }
                },
          child: Text(
            '粉丝勋章${hasMedalName ? ': $medalName' : ''}',
            style: style,
            strutStyle: strutStyle,
          ),
        );
      },
    );
  }

  Widget _buildSpaceTag(
    ColorScheme colorScheme,
    SpaceTag tag,
    TextStyle style,
    StrutStyle strutStyle,
  ) {
    final uri = tag.uri;
    final hasUri = uri != null && uri.isNotEmpty;
    final child = Text(
      tag.title ?? '',
      style: hasUri
          ? TextStyle(fontSize: 12, color: colorScheme.secondary)
          : style,
      strutStyle: strutStyle,
    );
    if (hasUri) {
      return GestureDetector(
        onTap: () => PiliScheme.routePushFromUrl(uri),
        child: child,
      );
    }
    return child;
  }

<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _buildBanWidget(ColorScheme colorScheme, bool isLight) {
    return Container(
      width: .infinity,
      decoration: BoxDecoration(
        borderRadius: const .all(.circular(6)),
        color: isLight ? colorScheme.errorContainer : colorScheme.error,
      ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      margin: const .only(left: 20, top: 8, right: 20),
=======
      margin: const .only(top: 8),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      margin: const .only(top: 8),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      margin: const .only(top: 8),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      padding: const .symmetric(horizontal: 8, vertical: 4),
      child: Text.rich(
        TextSpan(
          children: [
            WidgetSpan(
              alignment: .middle,
              child: Icon(
                Icons.info,
                size: 17,
                color: isLight
                    ? colorScheme.onErrorContainer
                    : colorScheme.onError,
              ),
            ),
            TextSpan(
              text: ' 该账号封禁中',
              style: TextStyle(
                color: isLight
                    ? colorScheme.onErrorContainer
                    : colorScheme.onError,
              ),
            ),
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Column _buildRight(ColorScheme colorScheme) => Column(
    spacing: 5,
    mainAxisSize: .min,
    children: [
      Row(
        children: UserInfoType.values
            .map(
              (e) => Expanded(
                child: _countWidget(
                  colorScheme: colorScheme,
                  type: e,
                ),
              ),
            )
            .expand((child) sync* {
              yield const SizedBox(
                height: 15,
                width: 1,
                child: VerticalDivider(),
              );
              yield child;
            })
            .skip(1)
            .toList(),
      ),
      Row(
        spacing: 10,
        mainAxisSize: .min,
        children: [
          if (!isOwner)
            IconButton.outlined(
              onPressed: () {
                if (Accounts.main.isLogin) {
                  int mid = int.parse(card.mid!);
                  Get.toNamed(
                    '/whisperDetail',
                    arguments: {
                      'talkerId': mid,
                      'name': card.name,
                      'face': card.face,
                      'mid': mid,
                      'isLive': live?.liveStatus == 1,
                    },
                  );
                }
              },
              icon: const Icon(Icons.mail_outline, size: 21),
              style: ButtonStyle(
                side: WidgetStatePropertyAll(
                  BorderSide(
                    width: 1.0,
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
                padding: const WidgetStatePropertyAll(.zero),
                tapTargetSize: .shrinkWrap,
                visualDensity: .compact,
              ),
            ),
          Expanded(
            child: FilledButton.tonal(
              onPressed: !isOwner && relation == -1 ? null : onFollow,
              style: ButtonStyle(
                padding: const WidgetStatePropertyAll(.zero),
                backgroundColor: relation != 0
                    ? WidgetStatePropertyAll(colorScheme.onInverseSurface)
                    : null,
                tapTargetSize: .padded,
                visualDensity: const VisualDensity(vertical: -1.8),
              ),
              child: Text.rich(
                style: relation != 0
                    ? TextStyle(color: colorScheme.outline)
                    : null,
                TextSpan(
                  children: [
                    if (relation == -1) ...[
                      WidgetSpan(
                        alignment: .middle,
                        child: Icon(
                          Icons.block,
                          size: 16,
                          color: colorScheme.outline,
                        ),
                      ),
                      const TextSpan(text: ' '),
                    ] else if (relation != 0 && relation != 128) ...[
                      WidgetSpan(
                        alignment: .middle,
                        child: Icon(
                          Icons.sort,
                          size: 16,
                          color: colorScheme.outline,
                        ),
                      ),
                      const TextSpan(text: ' '),
                    ],
                    TextSpan(
                      text: isOwner
                          ? '编辑资料'
                          : switch (relation) {
                              0 || -1 => '关注',
                              1 => '悄悄关注',
                              2 => '已关注',
                              // 3 => '回关',
                              4 || 6 => '已互关',
                              128 => '移除黑名单',
                              -10 => '特别关注', // 该状态码并不是官方状态码
                              _ => relation.toString(),
                            },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Column _buildActions(ColorScheme colorScheme) {
    WidgetStateProperty<Color>? overlayColor_;
    WidgetStateProperty<Color>? foregroundColor;
    WidgetStateProperty<Color>? backgroundColor;
    if (relation != 0) {
      overlayColor_ = overlayColor(colorScheme.outline);
      foregroundColor = WidgetStatePropertyAll(colorScheme.outline);
      backgroundColor = WidgetStatePropertyAll(colorScheme.onInverseSurface);
    }
    final follotBtn = FilledButton.tonal(
      onPressed: !isOwner && relation == -1 ? null : onFollow,
      style: ButtonStyle(
        tapTargetSize: .padded,
        padding: const WidgetStatePropertyAll(.zero),
        visualDensity: const VisualDensity(vertical: -1.8),
        overlayColor: overlayColor_,
        foregroundColor: foregroundColor,
        backgroundColor: backgroundColor,
      ),
      child: Text.rich(
        TextSpan(
          children: [
            if (relation == -1) ...[
              WidgetSpan(
                alignment: .middle,
                child: Icon(
                  Icons.block,
                  size: 16,
                  color: colorScheme.outline,
                ),
              ),
              const TextSpan(text: ' ', style: TextStyle(height: 1)),
            ] else if (relation != 0 && relation != 128) ...[
              WidgetSpan(
                alignment: .middle,
                child: Icon(
                  Icons.sort,
                  size: 16,
                  color: colorScheme.outline,
                ),
              ),
              const TextSpan(text: ' ', style: TextStyle(height: 1)),
            ],
            TextSpan(
              text: isOwner
                  ? '编辑资料'
                  : switch (relation) {
                      0 || -1 => '关注',
                      1 => '悄悄关注',
                      2 => '已关注',
                      // 3 => '回关',
                      4 || 6 => '已互关',
                      128 => '移除黑名单',
                      -10 => '特别关注', // 该状态码并不是官方状态码
                      _ => relation.toString(),
                    },
            ),
          ],
        ),
      ),
    );

    return Column(
      spacing: 5,
      mainAxisSize: .min,
      children: [
        Row(
          children: UserInfoType.values
              .map(
                (e) => Expanded(
                  child: _countWidget(
                    colorScheme: colorScheme,
                    type: e,
                  ),
                ),
              )
              .expand((child) sync* {
                yield const SizedBox(
                  height: 15,
                  width: 1,
                  child: VerticalDivider(),
                );
                yield child;
              })
              .skip(1)
              .toList(),
        ),
        Row(
          spacing: 10,
          mainAxisSize: .min,
          children: [
            if (!isOwner)
              IconButton.outlined(
                onPressed: () {
                  if (Accounts.main.isLogin) {
                    int mid = int.parse(card.mid!);
                    Get.toNamed(
                      '/whisperDetail',
                      arguments: {
                        'talkerId': mid,
                        'name': card.name,
                        'face': card.face,
                        'mid': mid,
                        'isLive': live?.liveStatus == 1,
                      },
                    );
                  }
                },
                icon: const Icon(Icons.mail_outline, size: 21),
                style: ButtonStyle(
                  visualDensity: .compact,
                  tapTargetSize: .shrinkWrap,
                  padding: const WidgetStatePropertyAll(.zero),
                  side: WidgetStatePropertyAll(
                    BorderSide(
                      width: 1.0,
                      color: colorScheme.outline.withValues(alpha: 0.3),
                    ),
                  ),
                ),
              ),
            Expanded(child: follotBtn),
          ],
        ),
      ],
    );
  }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  Widget _buildAvatar(ColorScheme scheme) {
    final pendant = card.pendant?.image;
    Widget child = PendantAvatar(
      card.face,
      size: kAvatarSize,
      pendentOffset: 12,
      badgeSize: 20,
      officialType: card.officialVerify?.type,
      vipStatus: card.vip?.status,
      pendantImage: pendant,
      roomId: live?.liveStatus == 1 ? live!.roomid : null,
      onTap: () => PageUtils.imageView(
        tag: hashCode.toString(),
        imgList: [SourceModel(url: card.face.http2https)],
      ),
    );
    if (pendant == null || pendant.isEmpty) {
      child = DecoratedBox(
        decoration: BoxDecoration(
          border: .all(width: 2, color: scheme.surface),
          shape: .circle,
        ),
        child: Padding(padding: const .all(2), child: child),
      );
    }
    return fromHero(
      tag: '${card.face}$hashCode',
      child: child,
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Column _buildV(
    BuildContext context,
    ColorScheme scheme,
    bool isLight,
    double width,
  ) {
    final imgUrls = images.collectionTopSimple?.top?.imgUrls;
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .start,
      children: [
        HeaderLayoutWidget(
          header: imgUrls != null && imgUrls.isNotEmpty
              ? _buildCollectionHeader(context, scheme, isLight, imgUrls, width)
              : _buildHeader(
                  context,
                  isLight,
                  width,
                  (isLight
                          ? images.imgUrl
                          : images.nightImgurl.isNullOrEmpty
                          ? images.imgUrl
                          : images.nightImgurl)
                      .http2https,
                ),
          avatar: _buildAvatar(scheme),
          actions: _buildRight(scheme),
        ),
        const SizedBox(height: 5),
        ..._buildLeft(context, scheme, isLight, true),
        if (card.prInfo?.content?.isNotEmpty ?? false)
          buildPrInfo(context, scheme, isLight, card.prInfo!),
        const SizedBox(height: 5),
      ],
    );
  }

=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _buildCollectionHeader(
    BuildContext context,
    ColorScheme scheme,
    bool isLight,
    List<TopImage> imgUrls,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    double width,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  ) {
    if (imgUrls.length == 1) {
      final img = imgUrls.first;
      final title = img.title;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      Widget child = _buildHeader(
        context,
        isLight,
        width,
=======
      Widget child = _buildCommonHeader(
        context,
        isLight,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      Widget child = _buildCommonHeader(
        context,
        isLight,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      Widget child = _buildCommonHeader(
        context,
        isLight,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        img.header,
        filter: false,
        fullCover: img.fullCover,
        alignment: Alignment(0.0, img.dy),
      );
      if (title != null) {
        return Stack(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
          fit: .passthrough,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
          fit: .passthrough,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
          fit: .passthrough,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          clipBehavior: .none,
          children: [
            child,
            Positioned(
              right: 0,
              bottom: 0,
              child: _headerWrapper(_headerTitle(title)),
            ),
          ],
        );
      }
      return child;
    }
    final controller = headerControllerBuilder();
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final memCacheWidth = width.cacheSize(context);
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    return GestureDetector(
      behavior: .opaque,
      onTap: () => PageUtils.imageView(
        initialPage: controller.page?.round() ?? 0,
        imgList: imgUrls.map((e) => SourceModel(url: e.fullCover)).toList(),
        onPageChanged: controller.jumpToPage,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      ),
      child: Stack(
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        tag: hashCode.toString(),
      ),
      child: Stack(
        fit: .passthrough,
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        clipBehavior: .none,
        children: [
          SizedBox(
            width: .infinity,
            height: kHeaderHeight,
            child: PageView.builder(
              controller: controller,
              itemCount: imgUrls.length,
              physics: tabBarScrollPhysics,
              itemBuilder: (context, index) {
                final img = imgUrls[index];
                return fromHero(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                  tag: img.fullCover,
                  child: CachedNetworkImage(
                    fit: .cover,
                    gaplessPlayback: true,
                    alignment: Alignment(0.0, img.dy),
                    height: kHeaderHeight,
                    width: width,
                    memCacheWidth: memCacheWidth,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                  tag: '${img.fullCover}$hashCode',
                  child: CachedNetworkImage(
                    fit: .cover,
                    height: kHeaderHeight,
                    gaplessPlayback: true,
                    alignment: Alignment(0.0, img.dy),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
                    imageUrl: ImageUtils.thumbnailUrl(img.header),
                    fadeInDuration: const Duration(milliseconds: 120),
                    fadeOutDuration: const Duration(milliseconds: 120),
                    placeholder: (_, _) =>
                        const SizedBox(width: .infinity, height: kHeaderHeight),
                  ),
                );
              },
            ),
          ),
          Positioned(
            right: 0,
            bottom: 3.5,
            child: _headerWrapper(
              HeaderTitle(
                images: imgUrls,
                pageController: controller,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: HeaderIndicator(
              length: imgUrls.length,
              pageController: controller,
            ),
          ),
        ],
      ),
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildHeader(
    BuildContext context,
    bool isLight,
    double width,
=======
  Widget _buildCommonHeader(
    BuildContext context,
    bool isLight,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  Widget _buildCommonHeader(
    BuildContext context,
    bool isLight,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  Widget _buildCommonHeader(
    BuildContext context,
    bool isLight,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    String imgUrl, {
    bool filter = true,
    String? fullCover,
    Alignment alignment = .center,
  }) {
    final img = fullCover ?? imgUrl;
    return GestureDetector(
      behavior: .opaque,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      onTap: () => PageUtils.imageView(imgList: [SourceModel(url: img)]),
      child: fromHero(
        tag: img,
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      onTap: () => PageUtils.imageView(
        imgList: [SourceModel(url: img)],
        tag: hashCode.toString(),
      ),
      child: fromHero(
        tag: '$img$hashCode',
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        child: CachedNetworkImage(
          fit: .cover,
          alignment: alignment,
          height: kHeaderHeight,
          gaplessPlayback: true,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
          width: width,
          memCacheWidth: width.cacheSize(context),
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
          imageUrl: ImageUtils.thumbnailUrl(imgUrl),
          placeholder: (_, _) =>
              const SizedBox(width: .infinity, height: kHeaderHeight),
          color: filter
              ? isLight
                    ? const Color(0x5DFFFFFF)
                    : const Color(0x8D000000)
              : null,
          colorBlendMode: filter
              ? isLight
                    ? .lighten
                    : .darken
              : null,
          fadeInDuration: const Duration(milliseconds: 120),
          fadeOutDuration: const Duration(milliseconds: 120),
        ),
      ),
    );
  }

  Widget buildPrInfo(
    BuildContext context,
    ColorScheme colorScheme,
    bool isLight,
    SpacePrInfo prInfo,
  ) {
    final textColor = ColourUtils.parseColor(
      isLight ? prInfo.textColor : prInfo.textColorNight,
    );
    String? icon = !isLight && prInfo.iconNight?.isNotEmpty == true
        ? prInfo.iconNight
        : prInfo.icon?.isNotEmpty == true
        ? prInfo.icon
        : null;

    Widget child = Container(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      margin: const .only(top: 8),
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      padding: const .symmetric(horizontal: 16, vertical: 10),
      color: ColourUtils.parseColor(
        isLight ? prInfo.bgColor : prInfo.bgColorNight,
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            CachedNetworkImage(
              height: 20,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              memCacheHeight: 20.cacheSize(context),
              imageUrl: ImageUtils.thumbnailUrl(icon),
              placeholder: (_, _) => const SizedBox.shrink(),
=======
              isCacheWidth: false,
              gaplessPlayback: true,
              imageUrl: ImageUtils.thumbnailUrl(icon),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
              isCacheWidth: false,
              gaplessPlayback: true,
              imageUrl: ImageUtils.thumbnailUrl(icon),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
              isCacheWidth: false,
              gaplessPlayback: true,
              imageUrl: ImageUtils.thumbnailUrl(icon),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
              fadeInDuration: .zero,
              fadeOutDuration: .zero,
            ),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: Text(
              card.prInfo!.content!,
              style: TextStyle(fontSize: 13, color: textColor),
            ),
          ),
          if (prInfo.url?.isNotEmpty ?? false) ...[
            const SizedBox(width: 10),
            Icon(
              Icons.keyboard_arrow_right,
              color: textColor,
            ),
          ],
        ],
      ),
    );
    if (prInfo.url?.isNotEmpty ?? false) {
      return GestureDetector(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        onTap: () => PageUtils.handleWebview(prInfo.url!),
=======
        onTap: () => PiliScheme.routePushFromUrl(prInfo.url!),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        onTap: () => PiliScheme.routePushFromUrl(prInfo.url!),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        onTap: () => PiliScheme.routePushFromUrl(prInfo.url!),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        child: child,
      );
    }
    return child;
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  Column _buildH(BuildContext context, ColorScheme scheme, bool isLight) =>
      Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        children: [
          // _buildHeader(context),
          const SizedBox(height: kToolbarHeight),
          Row(
            children: [
              const SizedBox(width: 20),
              Padding(
                padding: .only(
                  top: 10,
                  bottom: card.prInfo?.content?.isNotEmpty == true ? 0 : 10,
                ),
                child: _buildAvatar(scheme),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 5,
                child: Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .start,
                  children: [
                    const SizedBox(height: 10),
                    ..._buildLeft(context, scheme, isLight, false),
                    const SizedBox(height: 5),
                  ],
                ),
              ),
              Expanded(flex: 3, child: _buildRight(scheme)),
              const SizedBox(width: 20),
            ],
          ),
          if (card.prInfo?.content?.isNotEmpty ?? false)
            buildPrInfo(context, scheme, isLight, card.prInfo!),
        ],
      );

=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  Widget _buildChargeItem(
    ColorScheme colorScheme,
    List<Owner>? list,
    Object? count,
    String desc,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: .min,
        children: [
          avatars(
            gap: 10,
            colorScheme: colorScheme,
            users: list!.take(3),
          ),
          const SizedBox(width: 4),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: NumUtils.numFormat(count),
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                TextSpan(
                  text: desc,
                  style: TextStyle(
                    fontSize: 13,
                    color: colorScheme.outline,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.keyboard_arrow_right,
            size: 20,
            color: colorScheme.outline,
          ),
        ],
      ),
    );
  }

  Widget? _buildChargeAndGuard(ColorScheme colorScheme, bool isPortrait) {
    final children = [
      if (charges?.isNotEmpty ?? false)
        _buildChargeItem(
          colorScheme,
          charges,
          chargeCount,
          '人为TA充电',
          () => UpowerRankPage.toUpowerRank(
            mid: card.mid!,
            name: card.name!,
            count: chargeCount,
          ),
        ),
      if (guards?.isNotEmpty ?? false)
        _buildChargeItem(
          colorScheme,
          guards,
          guardCount,
          '人加入大航海',
          () => MemberGuard.toMemberGuard(
            mid: card.mid!,
            name: card.name!,
            count: guardCount,
          ),
        ),
    ];
    if (children.isNotEmpty) {
      Widget child;
      if (children.length == 1) {
        child = children.first;
      } else {
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
        child = isPortrait
            ? Row(mainAxisAlignment: .spaceBetween, children: children)
            : Wrap(spacing: 10, runSpacing: 6, children: children);
      }
      return Padding(
        padding: const .only(left: 20, right: 20, top: 6),
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        child = Row(
          spacing: isPortrait ? 0 : 10,
          mainAxisAlignment: isPortrait ? .spaceBetween : .start,
          children: children,
        );
      }
      return Padding(
        padding: const .only(top: 6),
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
        child: child,
      );
    }
    return null;
  }

  Widget _buildFollowedUp(
    ColorScheme colorScheme,
    FollowingsFollowedUpper item,
  ) {
    var list = item.items!;
    final flag = list.length > 3;
    if (flag) list = list.sublist(0, 3);
    Widget child = Padding(
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      padding: const .only(left: 20, top: 6, right: 20),
=======
      padding: const .only(top: 6),
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
      padding: const .only(top: 6),
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
      padding: const .only(top: 6),
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      child: Row(
        mainAxisSize: .min,
        children: [
          avatars(
            gap: 10,
            colorScheme: colorScheme,
            users: list,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              list.map((e) => e.name).join('、'),
              maxLines: 1,
              overflow: .ellipsis,
              style: TextStyle(
                fontSize: 13,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            '${flag ? '等${item.items!.length}人' : ''}也关注了TA',
            style: TextStyle(fontSize: 13, color: colorScheme.outline),
          ),
          Icon(
            Icons.keyboard_arrow_right,
            size: 20,
            color: colorScheme.outline,
          ),
        ],
      ),
    );
    return GestureDetector(
      onTap: () => FollowedPage.toFollowedPage(mid: card.mid, name: card.name),
      child: child,
    );
  }
}

class HeaderIndicator extends StatefulWidget {
  const HeaderIndicator({
    super.key,
    required this.length,
    required this.pageController,
  });

  final int length;
  final PageController pageController;

  @override
  State<HeaderIndicator> createState() => _HeaderIndicatorState();
}

class _HeaderIndicatorState extends State<HeaderIndicator> {
  late double _progress;

  @override
  void initState() {
    super.initState();
    _updateProgress();
    widget.pageController.addListener(_listener);
  }

  void _listener() {
    _updateProgress();
    setState(() {});
  }

  void _updateProgress() {
    _progress = ((widget.pageController.page ?? 0) + 1) / widget.length;
  }

  @override
  void dispose() {
    widget.pageController.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      // ignore: deprecated_member_use
      year2023: true,
      minHeight: 3.5,
      backgroundColor: const Color(0xA09E9E9E),
      value: _progress,
    );
  }
}

class HeaderTitle extends StatefulWidget {
  const HeaderTitle({
    super.key,
    required this.images,
    required this.pageController,
  });

  final List<TopImage> images;
  final PageController pageController;

  @override
  State<HeaderTitle> createState() => _HeaderTitleState();
}

class _HeaderTitleState extends State<HeaderTitle> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _updateIndex();
    widget.pageController.addListener(_listener);
  }

  void _listener() {
    _updateIndex();
    setState(() {});
  }

  void _updateIndex() {
    _index = widget.pageController.page?.round() ?? 0;
  }

  @override
  void dispose() {
    widget.pageController.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.images[_index].title;
    if (title == null) return const SizedBox.shrink();
    return _headerTitle(title);
  }
}

Widget _headerTitle(TopTitle title) {
  try {
    return Column(
      crossAxisAlignment: .end,
      children: [
        Text(
          title.title!,
          maxLines: 1,
          overflow: .ellipsis,
          style: const TextStyle(fontSize: 12, color: Colors.white),
        ),
        if (title.subTitle?.isNotEmpty ?? false)
          Text(
            title.subTitle!,
            style: TextStyle(
              fontSize: 12,
              fontFamily: Assets.digitalNum,
              color: title.subTitleColorFormat?.colors?.isNotEmpty == true
                  ? ColourUtils.parseMedalColor(
                      title.subTitleColorFormat!.colors!.last,
                    )
                  : Colors.white,
            ),
          ),
      ],
    );
  } catch (e, s) {
    if (kDebugMode) {
      Utils.reportError(e, s);
    }
    return const SizedBox.shrink();
  }
}

Widget _headerWrapper(Widget child) {
  return IgnorePointer(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 125),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: .centerLeft,
            end: .centerRight,
            colors: [
              Colors.transparent,
              Colors.black12,
              Colors.black38,
              Colors.black45,
            ],
          ),
        ),
        child: Padding(
          padding: const .only(left: 15, right: 5, bottom: 2),
          child: child,
        ),
      ),
    ),
  );
}
