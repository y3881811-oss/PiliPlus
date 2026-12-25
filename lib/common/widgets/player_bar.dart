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

import 'dart:math' as math;

import 'package:PiliPlus/common/widgets/slotted_layout_helper.dart';
import 'package:flutter/rendering.dart'
    show BoxHitTestResult, TransformLayer, BoxParentData;
import 'package:flutter/widgets.dart';

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
enum PlayerBarType { left, right, title }
=======
enum PlayerBarType { left, right }
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
enum PlayerBarType { left, right }
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
enum PlayerBarType { left, right }
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

class PlayerBar
    extends SlottedMultiChildRenderObjectWidget<PlayerBarType, RenderBox> {
  const PlayerBar({
    super.key,
    required this.left,
    required this.right,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    this.title,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  });

  final Widget left;
  final Widget right;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  final Widget? title;
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  RenderPlayerBar createRenderObject(BuildContext context) {
    return RenderPlayerBar();
  }

  @override
  Widget? childForSlot(slot) => switch (slot) {
    .left => left,
    .right => right,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    .title => title,
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  };

  @override
  Iterable<PlayerBarType> get slots => PlayerBarType.values;
}

class RenderPlayerBar extends RenderBox
    with
        SlottedContainerRenderObjectMixin<PlayerBarType, RenderBox>,
        SlottedLayoutMixin<PlayerBarType> {
  RenderBox get left => childForSlot(.left)!;
  RenderBox get right => childForSlot(.right)!;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  RenderBox? get title => childForSlot(.title);
=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  Iterable<PlayerBarType> get slots => PlayerBarType.values;

  Matrix4? _transform;

  @override
  void performLayout() {
    _transform = null;
    final maxWidth = constraints.maxWidth;

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    final title = this.title;
    if (title != null) {
      final c = constraints.loosen();
      final left = this.left..layout(c, parentUsesSize: true);
      final right = this.right..layout(c, parentUsesSize: true);
      final leftSize = left.size;
      final rightSize = right.size;

      title.layout(
        BoxConstraints(
          maxWidth: math.max(0, maxWidth - leftSize.width - rightSize.width),
        ),
        parentUsesSize: true,
      );

      final titleSize = title.size;
      final height = math.max(
        math.max(leftSize.height, rightSize.height),
        titleSize.height,
      );

      setOffset(left, Offset(0, (height - leftSize.height) / 2));
      setOffset(
        right,
        Offset(maxWidth - rightSize.width, (height - rightSize.height) / 2),
      );
      setOffset(title, Offset(leftSize.width, (height - titleSize.height) / 2));

      size = constraints.constrainDimensions(maxWidth, height);
      return;
    }

=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    final c = constraints.copyWith(maxWidth: .infinity);
    final left = this.left..layout(c, parentUsesSize: true);
    final right = this.right..layout(c, parentUsesSize: true);

    final leftSize = left.size;
    final rightSize = right.size;

    final leftParentData = left.parentData as BoxParentData;
    final rightParentData = right.parentData as BoxParentData;

    final leftWidth = leftSize.width;
    final rightWidth = rightSize.width;
    final totalWidth = leftWidth + rightWidth;
    final height = math.max(leftSize.height, rightSize.height);
    size = constraints.constrainDimensions(maxWidth, height);

    leftParentData.offset = Offset(0.0, (height - leftSize.height) / 2);
    if (totalWidth <= maxWidth) {
      rightParentData.offset = Offset(
        maxWidth - rightWidth,
        (height - rightSize.height) / 2,
      );
    } else {
      final scale = maxWidth / totalWidth;
      _transform = Matrix4.identity()
        ..translateByDouble(0.0, height * (1 - scale) / 2, 0.0, 1.0)
        ..scaleByDouble(scale, scale, scale, 1.0);
      rightParentData.offset = Offset(
        leftWidth,
        (height - rightSize.height) / 2,
      );
    }
  }

  void defaultPaint(PaintingContext context, Offset offset) {
    for (final child in children) {
      context.paintChild(child, getOffset(child) + offset);
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_transform != null) {
      layer = context.pushTransform(
        needsCompositing,
        offset,
        _transform!,
        defaultPaint,
        oldLayer: layer as TransformLayer?,
      );
    } else {
      defaultPaint(context, offset);
      layer = null;
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return result.addWithPaintTransform(
      transform: _transform,
      position: position,
      hitTest: (result, position) {
        return super.hitTestChildren(result, position: position);
      },
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    final Offset offset = getOffset(child);
    if (_transform != null) {
      transform
        ..translateByDouble(offset.dx * _transform!.storage[0], offset.dy, 0, 1)
        ..multiply(_transform!);
    } else {
      transform.translateByDouble(offset.dx, offset.dy, 0, 1);
    }
  }
}
