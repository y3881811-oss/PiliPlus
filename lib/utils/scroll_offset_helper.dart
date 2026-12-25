import 'dart:math' as math;

import 'package:PiliPlus/models_new/video/video_detail/episode.dart' as ugc;
import 'package:material_ui/material_ui.dart';

const double _kTopPadding = 7;
const double _kBottomPadding = 100;

const double _kItemHeight = 112;
const double _kMultiItemHeight = 167;

double adjustScrollOffset({
  double extent = _kItemHeight,
  required double offset,
  required double remain,
  required double viewportDimension,
  bool isReversed = false,
}) {
  if (isReversed) {
    final total = offset + extent;
    if (total >= viewportDimension) {
      return total - viewportDimension;
    } else if (total < viewportDimension) {
      return 0.0;
    }
  }
  final total = remain + extent;
  if (total < viewportDimension) {
    return math.max(0.0, offset - viewportDimension + total);
  }
  return offset;
}

double calcItemHeight(ugc.BaseEpisodeItem episode) {
  if (episode is ugc.EpisodeItem && episode.pages!.length > 1) {
    return _kMultiItemHeight; // 110 + 2 + 10 + 45
  }
  return _kItemHeight;
}

(double height, double offset, double remain) calcItemOffset({
  required int index,
  required List<ugc.BaseEpisodeItem> episodes,
  bool isReversed = false,
  double topPadding = _kTopPadding,
  double bottomPadding = _kBottomPadding,
}) {
  double offset = 0;
  for (var i = 0; i < index; i++) {
    offset += calcItemHeight(episodes[i]);
  }
  final remain = (episodes.length - index - 1) * _kItemHeight /* min */;
  return (
    calcItemHeight(episodes[index]),
    offset + (isReversed ? bottomPadding : topPadding),
    remain + (isReversed ? topPadding : bottomPadding),
  );
}

(double offset, double remain) calcFixedItemOffset({
  required int index,
  required int itemCount,
  double extent = _kItemHeight,
  double topPadding = _kTopPadding,
  double bottomPadding = _kBottomPadding,
}) {
  final offset = extent * index;
  final remain = (itemCount - index - 1) * extent;
  return (offset + topPadding, remain + bottomPadding);
}

const double kPageItemExtent = 150;

double calcPageItemOffset({
  required int index,
  required int itemCount,
  double extent = kPageItemExtent,
  required double viewportDimension,
}) {
  if (index <= 0) return 0.0;
  final halfExtent = extent / 2.0;
  final offset = math.max(0.0, index * extent - halfExtent);
  final remain = (itemCount - index - 1) * extent;
  final total = remain + extent + halfExtent;
  if (total < viewportDimension) {
    return math.max(0.0, offset - viewportDimension + total);
  }
  return offset;
}

double calcPageItemOffsetSeparated({
  required int index,
  required int itemCount,
  required double extent,
  required double separator,
  required double viewportDimension,
}) {
  if (index <= 0) return 0.0;
  final totalExtent = extent + separator;
  final halfExtent = extent / 2.0;
  final offset = math.max(
    0.0,
    index * totalExtent - halfExtent,
  );
  final remain = (itemCount - index - 1) * totalExtent;
  final total = remain + extent + halfExtent;
  if (total < viewportDimension) {
    return math.max(0.0, offset - viewportDimension + total);
  }
  return offset;
}

mixin ScrollOffsetMixin<T extends StatefulWidget> on State<T> {
  int get itemIndex;
  int get itemCount;
  ScrollController get scrollController;

  void jumpToCurrent([_]) {
    final position = scrollController.position;
    final (double offset, double remain) = calcFixedItemOffset(
      index: itemIndex,
      itemCount: itemCount,
    );
    final adjustOffset = adjustScrollOffset(
      offset: offset,
      remain: remain,
      viewportDimension: position.viewportDimension,
    );
    position.jumpTo(adjustOffset);
  }
}
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

double calcItemCenteredOffset({
  required int index,
  required int itemCount,
  required double extent,
  required double viewportDimension,
  double padding = 0.0,
}) {
  if (index <= 0) return 0.0;
  final halfExtent = extent / 2.0;
  final halfViewport = viewportDimension / 2;
  final offset = math.max(
    0.0,
    index * extent + padding + halfExtent - halfViewport,
  );
  final remain = (itemCount - index - 1) * extent + padding;
  final total = remain + halfViewport + halfExtent;
  if (total < viewportDimension) {
    return math.max(0.0, offset - viewportDimension + total);
  }
  return offset;
}
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
