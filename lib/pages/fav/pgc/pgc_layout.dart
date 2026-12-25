<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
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
import 'package:PiliPlus/common/widgets/slotted_layout_helper.dart';
import 'package:material_ui/material_ui.dart';

enum PgcType { toolbar, body }

class PgcLayout
    extends SlottedMultiChildRenderObjectWidget<PgcType, RenderBox> {
  const PgcLayout({
    super.key,
    required this.body,
    required this.toolbar,
  });

  final Widget body;
  final Widget toolbar;

  @override
  Iterable<PgcType> get slots => PgcType.values;

  @override
  Widget childForSlot(slot) => switch (slot) {
    .toolbar => toolbar,
    .body => body,
  };

  @override
  SlottedContainerRenderObjectMixin<PgcType, RenderBox> createRenderObject(
    BuildContext context,
  ) {
    return _RenderPgcLayout();
  }
}

class _RenderPgcLayout extends RenderBox
    with
        SlottedContainerRenderObjectMixin<PgcType, RenderBox>,
        SlottedLayoutMixin {
  RenderBox get body => childForSlot(.body)!;
  RenderBox get toolbar => childForSlot(.toolbar)!;

  @override
  Iterable<PgcType> get slots => PgcType.values;

  @override
  void performLayout() {
    final constraints = this.constraints;
    size = constraints.biggest;

    final body = this.body..layout(constraints);
    setOffset(body, .zero);

    final toolbar = this.toolbar
      ..layout(BoxConstraints.tightFor(width: constraints.maxWidth));
    setOffset(toolbar, Offset(0, constraints.maxHeight));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    void doPaint(RenderBox child) {
      context.paintChild(child, getOffset(child) + offset);
    }

    doPaint(body);
    doPaint(toolbar);
  }
}
