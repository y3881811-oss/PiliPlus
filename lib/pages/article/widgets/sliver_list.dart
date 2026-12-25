// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
// ignore_for_file: prefer_initializing_formals

=======
>>>>>>> 72422c23d816e7d0b227f43f8917b04a1e2c2dd2
=======
>>>>>>> c9e6c2f78fb11f5ecad8533881e39d192595a312
=======
>>>>>>> 8800b6e05ae68101b538487fe441999dc9878062
import 'package:PiliPlus/pages/article/widgets/sliver_to_box_adapter.dart'
    show ArticleRenderSliverMixin;
import 'package:flutter/rendering.dart' show RenderSliverList;
import 'package:flutter/widgets.dart';

class ArticleSliverList extends SliverList {
  const ArticleSliverList({
    super.key,
    required super.delegate,
    required this.isArticle,
  });

  final bool isArticle;

  ArticleSliverList.builder({
    super.key,
    required super.itemBuilder,
    super.findChildIndexCallback,
    super.itemCount,
    super.addAutomaticKeepAlives,
    super.addRepaintBoundaries,
    super.addSemanticIndexes,
    super.semanticIndexOffset,
    required this.isArticle,
  }) : super.builder();

  @override
  RenderSliverList createRenderObject(BuildContext context) {
    final element = context as SliverMultiBoxAdaptorElement;
    if (isArticle) {
      return RenderArticleSliverList(childManager: element);
    }
    return RenderSliverList(childManager: element);
  }
}

class RenderArticleSliverList extends RenderSliverList
    with ArticleRenderSliverMixin {
  RenderArticleSliverList({required super.childManager});
}
