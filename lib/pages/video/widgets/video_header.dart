/*
 * This file is part of PiliPlus
 *
 * PiliPlus is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * PiliPlus is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with PiliPlus.  If not, see <https://www.gnu.org/licenses/>.
 */

// ignore_for_file: library_private_types_in_public_api

import 'dart:math' as math;

import 'package:PiliPlus/common/style.dart';
import 'package:flutter/foundation.dart' show clampDouble;
import 'package:flutter/rendering.dart'
    show SliverGeometry, RenderSliverSingleBoxAdapter, SliverConstraints;
import 'package:material_ui/material_ui.dart';
import 'package:piliplus_share/video_box_constraints.dart';

const _kMinExtent = kToolbarHeight;

typedef VideoHeaderCallback = void Function(
<<<<<<< HEAD
  double videoHeight,
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  double minVideoHeight,
  double maxVideoHeight,
);

class VideoHeader extends SingleChildRenderObjectWidget {
  const VideoHeader({
    super.key,
<<<<<<< HEAD
=======
    required this.ratio,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required this.isVertical,
    required this.isFullScreen,
    required this.padding,
    required this.callback,
<<<<<<< HEAD
    required super.child,
  });

=======
    required this.controller,
    required super.child,
  });

  final double ratio;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  final bool isVertical;
  final bool isFullScreen;
  final EdgeInsets padding;
  final VideoHeaderCallback callback;
<<<<<<< HEAD
=======
  final ScrollController controller;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderVideoHeader(
<<<<<<< HEAD
=======
      ratio: ratio,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      isVertical: isVertical,
      isFullScreen: isFullScreen,
      padding: padding,
      callback: callback,
<<<<<<< HEAD
=======
      controller: controller,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderVideoHeader renderObject,
  ) {
    renderObject
<<<<<<< HEAD
=======
      ..ratio = ratio
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      ..padding = padding
      ..isVertical = isVertical
      ..isFullScreen = isFullScreen;
  }
}

class _RenderVideoHeader extends RenderSliverSingleBoxAdapter {
  _RenderVideoHeader({
<<<<<<< HEAD
=======
    required this._ratio,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required this._isVertical,
    required this._isFullScreen,
    required this.padding,
    required this._callback,
<<<<<<< HEAD
  });

  final VideoHeaderCallback _callback;

  EdgeInsets padding;

=======
    required this._controller,
  });

  final VideoHeaderCallback _callback;
  final ScrollController _controller;

  EdgeInsets padding;

  bool _isDirty = false;

  double _ratio;
  set ratio(double value) {
    if (_ratio == value) return;
    _ratio = value;
    _isDirty = true;
    markNeedsLayout();
  }

  double _lastOffset = 0.0;

>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  bool _isFullScreen;
  bool get isFullScreen => _isFullScreen;
  set isFullScreen(bool value) {
    if (_isFullScreen == value) return;
<<<<<<< HEAD
=======
    if (value) {
      _lastOffset = constraints.scrollOffset;
    } else {
      _controller.positions.single.correctPixels(_lastOffset);
    }
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    _isFullScreen = value;
    markNeedsLayout();
  }

  bool _isVertical;
  bool get isVertical => _isVertical;
  set isVertical(bool value) {
    if (_isVertical == value) return;
    _isVertical = value;
    markNeedsLayout();
  }

  late double _videoHeight;
  late double _minVideoHeight;
  late double _maxVideoHeight;
  SliverConstraints? _constraints;
  void _initIfNeeded(SliverConstraints constraints) {
<<<<<<< HEAD
    if (_constraints == constraints) {
=======
    if (!_isDirty && _constraints == constraints) {
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      _initVideoHeight();
      return;
    }

<<<<<<< HEAD
=======
    _isDirty = false;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    _constraints = constraints;
    final crossExtent = constraints.crossAxisExtent;
    final mainExtent = constraints.viewportMainAxisExtent + padding.top;
    final double shortestSide, longestSide;
    if (crossExtent > mainExtent) {
      longestSide = crossExtent;
      shortestSide = mainExtent;
    } else {
      longestSide = mainExtent;
      shortestSide = crossExtent;
    }
    _minVideoHeight = shortestSide / Style.aspectRatio16x9;
<<<<<<< HEAD
    _maxVideoHeight = math.max(longestSide * 0.65, shortestSide);
=======
    final maxHeight = longestSide * 0.65;
    _maxVideoHeight = _isVertical
        ? math.min(maxHeight, shortestSide / _ratio)
        : maxHeight;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    _initVideoHeight();
  }

  void _initVideoHeight() {
    _videoHeight = isVertical ? _maxVideoHeight : _minVideoHeight;
<<<<<<< HEAD
    _callback(_videoHeight, _minVideoHeight, _maxVideoHeight);
=======
    _callback(_minVideoHeight, _maxVideoHeight);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }

  @override
  void performLayout() {
    final constraints = this.constraints;

    if (isFullScreen) {
      final crossExtent = constraints.crossAxisExtent;
      final mainExtent = constraints.viewportMainAxisExtent;
      child!.layout(
        VideoBoxConstraints.tightFor(
          width: crossExtent,
          height: mainExtent,
          videoHeight: mainExtent,
          minVideoHeight: mainExtent,
        ),
      );
      geometry = SliverGeometry(
        scrollExtent: mainExtent,
        paintExtent: mainExtent,
        layoutExtent: mainExtent,
        maxPaintExtent: mainExtent,
        maxScrollObstructionExtent: _kMinExtent,
        cacheExtent: mainExtent,
      );
    } else {
      _initIfNeeded(constraints);

      final double shrinkOffset = math.min(
        constraints.scrollOffset,
        _videoHeight,
      );
      final childExtent = math.max(_kMinExtent, _videoHeight - shrinkOffset);
      final childSize = Size(constraints.crossAxisExtent, childExtent);
      child!.layout(
        VideoBoxConstraints.tight(
          childSize,
          videoHeight: _videoHeight,
          minVideoHeight: _minVideoHeight,
        ),
      );
      final double effectiveRemainingPaintExtent = math.max(
        0,
        constraints.remainingPaintExtent - constraints.overlap,
      );
      final double layoutExtent = clampDouble(
        _videoHeight - constraints.scrollOffset,
        0.0,
        effectiveRemainingPaintExtent,
      );
      geometry = SliverGeometry(
        scrollExtent: _videoHeight,
        paintOrigin: constraints.overlap,
        paintExtent: math.min(childExtent, effectiveRemainingPaintExtent),
        layoutExtent: layoutExtent,
        maxPaintExtent: _videoHeight,
        maxScrollObstructionExtent: _kMinExtent,
        cacheExtent: layoutExtent > 0.0
            ? -constraints.cacheOrigin + layoutExtent
            : layoutExtent,
        hasVisualOverflow: false,
      );
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (child != null && geometry!.visible) {
      context.paintChild(child!, offset);
    }
  }

  @override
  double childMainAxisPosition(RenderBox child) => 0.0;
}
