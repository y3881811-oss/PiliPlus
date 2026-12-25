<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
// ignore_for_file: library_private_types_in_public_api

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

<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'dart:math' as math;

import 'package:PiliPlus/common/widgets/slotted_layout_helper.dart';
import 'package:flutter/rendering.dart' show ChildLayoutHelper;
import 'package:material_ui/material_ui.dart';

class SimpleScaffold extends StatelessWidget {
  const SimpleScaffold({
    super.key,
    this.backgroundColor,
    this.fab,
    this.appBar,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
    this.extendBodyBehindAppBar = false,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    this.extendBodyBehindAppBar = false,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    this.extendBodyBehindAppBar = false,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required this.body,
  });

  final Color? backgroundColor;
  final Widget? fab;
  final Widget? appBar;
  final Widget body;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
  final bool extendBodyBehindAppBar;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  final bool extendBodyBehindAppBar;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  final bool extendBodyBehindAppBar;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      child: ScaffoldLayout(
        fab: fab,
        appBar: appBar,
        body: body,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
        extendBodyBehindAppBar: extendBodyBehindAppBar,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
        extendBodyBehindAppBar: extendBodyBehindAppBar,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
        extendBodyBehindAppBar: extendBodyBehindAppBar,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      ),
    );
  }
}

enum ScaffoldType { fab, appBar, body }

class ScaffoldLayout
    extends SlottedMultiChildRenderObjectWidget<ScaffoldType, RenderBox> {
  const ScaffoldLayout({
    super.key,
    this.fab,
    this.appBar,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
    this.extendBodyBehindAppBar = false,
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    this.extendBodyBehindAppBar = false,
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    this.extendBodyBehindAppBar = false,
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    required this.body,
  });

  final Widget? fab;
  final Widget? appBar;
  final Widget body;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
  final bool extendBodyBehindAppBar;
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
  final bool extendBodyBehindAppBar;
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
  final bool extendBodyBehindAppBar;
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062

  @override
  Iterable<ScaffoldType> get slots => ScaffoldType.values;

  @override
  Widget? childForSlot(slot) => switch (slot) {
    .fab => fab,
    .appBar => appBar,
    .body => body,
  };

  @override
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  SlottedContainerRenderObjectMixin<ScaffoldType, RenderBox> createRenderObject(
    BuildContext context,
  ) {
    return _RenderScaffoldLayout();
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  _RenderScaffoldLayout createRenderObject(BuildContext context) {
    return _RenderScaffoldLayout(
      extendBodyBehindAppBar: extendBodyBehindAppBar,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderScaffoldLayout renderObject,
  ) {
    renderObject.extendBodyBehindAppBar = extendBodyBehindAppBar;
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  }
}

class _RenderScaffoldLayout extends RenderBox
    with
        SlottedContainerRenderObjectMixin<ScaffoldType, RenderBox>,
        SlottedLayoutMixin {
  RenderBox? get fab => childForSlot(.fab);
  RenderBox? get appBar => childForSlot(.appBar);
  RenderBox get body => childForSlot(.body)!;

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  _RenderScaffoldLayout({
    required this._extendBodyBehindAppBar,
  });

  bool _extendBodyBehindAppBar;
  set extendBodyBehindAppBar(bool value) {
    if (_extendBodyBehindAppBar == value) return;
    _extendBodyBehindAppBar = value;
    markNeedsLayout();
  }

<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
  @override
  Iterable<ScaffoldType> get slots => ScaffoldType.values;

  @override
  void performLayout() {
    final constraints = this.constraints;
    size = constraints.biggest;

    final Offset bodyOffset;
    final BoxConstraints bodyConstraints;

    final appBar = this.appBar;
    if (appBar != null) {
      final appBarHeight = ChildLayoutHelper.layoutChild(
        appBar,
        BoxConstraints.tightFor(width: constraints.maxWidth),
      ).height;
      setOffset(appBar, .zero);

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
      bodyOffset = Offset(0, appBarHeight);
      bodyConstraints = BoxConstraints.tightFor(
        width: constraints.maxWidth,
        height: math.max(constraints.maxHeight - appBarHeight, 0.0),
      );
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
      if (_extendBodyBehindAppBar) {
        bodyOffset = .zero;
        bodyConstraints = constraints;
      } else {
        bodyOffset = Offset(0, appBarHeight);
        bodyConstraints = BoxConstraints.tightFor(
          width: constraints.maxWidth,
          height: math.max(constraints.maxHeight - appBarHeight, 0.0),
        );
      }
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    } else {
      bodyOffset = .zero;
      bodyConstraints = constraints;
    }

    final body = this.body..layout(bodyConstraints);
    setOffset(body, bodyOffset);

    final fab = this.fab;
    if (fab != null) {
      final fabSize = ChildLayoutHelper.layoutChild(fab, constraints.loosen());
      setOffset(
        fab,
        Offset(
          constraints.maxWidth - fabSize.width,
          constraints.maxHeight - fabSize.height,
        ),
      );
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    void doPaint(RenderBox? child) {
      if (child != null) {
        context.paintChild(child, getOffset(child) + offset);
      }
    }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
    doPaint(appBar);
    doPaint(body);
=======
    doPaint(body);
    doPaint(appBar);
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
    doPaint(body);
    doPaint(appBar);
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
    doPaint(body);
    doPaint(appBar);
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
    doPaint(fab);
  }
}
