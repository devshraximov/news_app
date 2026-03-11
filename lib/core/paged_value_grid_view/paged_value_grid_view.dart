import 'package:flutter/gestures.dart';

import 'package:news_app/news_app.dart';

class PagedValueGridView<K, V> extends StatefulWidget {
  const PagedValueGridView({
    super.key,
    required this.controller,
    required this.gridDelegate,
    required this.itemBuilder,
    required this.emptyBuilder,
    required this.loadMoreErrorBuilder,
    required this.loadMoreIndicatorBuilder,
    required this.loadingBuilder,
    required this.errorBuilder,
    this.loadMoreTriggerIndex = 3,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.scrollController,
    this.primary,
    this.physics,
    this.shrinkWrap = false,
    this.padding,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.isFromBottomSheet = true,
    this.cacheExtent,
    this.semanticChildCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
  });

  final PagedValueNotifier<K, V> controller;

  final SliverGridDelegate gridDelegate;

  final PagedValueScrollViewIndexedWidgetBuilder<V> itemBuilder;

  final WidgetBuilder emptyBuilder;

  final PagedValueScrollViewLoadMoreErrorBuilder loadMoreErrorBuilder;

  final WidgetBuilder loadMoreIndicatorBuilder;

  final WidgetBuilder loadingBuilder;

  final Widget Function(BuildContext, String errorMessage) errorBuilder;

  final int loadMoreTriggerIndex;

  final Axis scrollDirection;

  final bool reverse;

  final ScrollController? scrollController;

  final bool? primary;

  final ScrollPhysics? physics;

  final bool shrinkWrap;

  final EdgeInsetsGeometry? padding;

  final bool addAutomaticKeepAlives;

  final bool addRepaintBoundaries;

  final bool addSemanticIndexes;

  final bool isFromBottomSheet;

  final double? cacheExtent;

  final int? semanticChildCount;

  final DragStartBehavior dragStartBehavior;

  final ScrollViewKeyboardDismissBehavior keyboardDismissBehavior;

  final String? restorationId;

  final Clip clipBehavior;

  @override
  State<PagedValueGridView<K, V>> createState() =>
      _PagedValueGridViewState<K, V>();
}

class _PagedValueGridViewState<K, V> extends State<PagedValueGridView<K, V>> {
  PagedValueNotifier<K, V> get _controller => widget.controller;

  bool _hasRequestedNextPage = false;

  @override
  void initState() {
    super.initState();
    _controller.doInitialLoad();
  }

  @override
  void didUpdateWidget(covariant PagedValueGridView<K, V> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_controller != oldWidget.controller) {
      _hasRequestedNextPage = false;
      _controller.doInitialLoad();
    }
  }

  @override
  Widget build(BuildContext context) => PagedValueListenableBuilder<K, V>(
    valueListenable: _controller,
    builder:
        (context, value, _) => value.when(
          (items, nextPageKey, error) {
            if (items.isEmpty) {
              return widget.emptyBuilder(context);
            }

            return GridView.builder(
              scrollDirection: widget.scrollDirection,
              reverse: widget.reverse,
              controller: widget.scrollController,
              primary: widget.primary,
              physics: widget.physics,
              shrinkWrap: widget.shrinkWrap,
              padding: widget.padding,
              addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
              addRepaintBoundaries: widget.addRepaintBoundaries,
              addSemanticIndexes: widget.addSemanticIndexes,
              cacheExtent: widget.cacheExtent,
              semanticChildCount: widget.semanticChildCount,
              dragStartBehavior: widget.dragStartBehavior,
              keyboardDismissBehavior: widget.keyboardDismissBehavior,
              restorationId: widget.restorationId,
              clipBehavior: widget.clipBehavior,
              itemCount:
                  widget.isFromBottomSheet
                      ? value.itemCount + 1
                      : value.itemCount,
              gridDelegate: widget.gridDelegate,
              itemBuilder: (context, index) {
                if (!_hasRequestedNextPage) {
                  final newPageRequestTriggerIndex =
                      items.length - widget.loadMoreTriggerIndex;
                  final isBuildingTriggerIndexItem =
                      index == newPageRequestTriggerIndex;
                  if (nextPageKey != null && isBuildingTriggerIndexItem) {
                    WidgetsBinding.instance.addPostFrameCallback((_) async {
                      if (error == null) {
                        await _controller.loadMore(nextPageKey);
                      }
                      _hasRequestedNextPage = false;
                    });
                    _hasRequestedNextPage = true;
                  }
                }

                if (index == items.length) {
                  if (error != null) {
                    return widget.loadMoreErrorBuilder(context, error);
                  }
                  return widget.loadMoreIndicatorBuilder(context);
                }

                return widget.itemBuilder(context, items, index);
              },
            );
          },
          loading: () => widget.loadingBuilder(context),
          error: (error) => widget.errorBuilder(context, error),
        ),
  );
}
