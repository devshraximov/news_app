import 'package:news_app/news_app.dart';

class PagedSliverList<T> extends StatefulWidget {
  const PagedSliverList({
    super.key,
    required this.items,
    required this.itemBuilder,
    required this.hasMore,
    required this.onLoadMore,
    required this.onRefresh,
    this.isLoading = false,
    this.error,
    this.loadMoreTriggerIndex = 3,
    this.emptyBuilder,
    this.loadMoreIndicatorBuilder,
    this.loadMoreErrorBuilder,
    this.loadingBuilder,
    this.errorBuilder,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  });

  final List<T> items;
  final bool hasMore;
  final bool isLoading;
  final String? error;

  final Future<void> Function() onLoadMore;
  final Future<void> Function() onRefresh;

  final PagedItemBuilder<T> itemBuilder;
  final WidgetBuilder? emptyBuilder;
  final WidgetBuilder? loadingBuilder;
  final Widget Function(BuildContext, String)? errorBuilder;
  final WidgetBuilder? loadMoreIndicatorBuilder;
  final LoadMoreErrorBuilder? loadMoreErrorBuilder;

  final int loadMoreTriggerIndex;
  final EdgeInsetsGeometry padding;

  @override
  State<PagedSliverList<T>> createState() => _PagedSliverListState<T>();
}

class _PagedSliverListState<T> extends State<PagedSliverList<T>> {
  bool _hasRequestedNextPage = false;

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading && widget.items.isEmpty) {
      return widget.loadingBuilder?.call(context) ??
          const Center(child: CircularProgressIndicator());
    }

    if (widget.error != null && widget.items.isEmpty) {
      return widget.errorBuilder?.call(context, widget.error!) ??
          Center(child: Text('Error: ${widget.error}'));
    }

    if (widget.items.isEmpty) {
      return widget.emptyBuilder?.call(context) ??
          const Center(child: Text("No data"));
    }

    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: widget.padding,
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (!_hasRequestedNextPage) {
                    final triggerIndex =
                        widget.items.length - widget.loadMoreTriggerIndex;
                    final isTrigger = index == triggerIndex;
                    if (widget.hasMore && isTrigger) {
                      WidgetsBinding.instance.addPostFrameCallback((_) async {
                        await widget.onLoadMore();
                        _hasRequestedNextPage = false;
                      });
                      _hasRequestedNextPage = true;
                    }
                  }

                  if (index == widget.items.length) {
                    if (widget.error != null) {
                      return widget.loadMoreErrorBuilder?.call(
                            context,
                            widget.error!,
                          ) ??
                          Center(
                            child: TextButton(
                              onPressed: widget.onLoadMore,
                              child: const Text("Retry"),
                            ),
                          );
                    }
                    return widget.loadMoreIndicatorBuilder?.call(context) ??
                        const Center(child: CircularProgressIndicator());
                  }

                  return widget.itemBuilder(context, widget.items, index);
                },
                childCount:
                    widget.items.length +
                    (widget.hasMore || widget.error != null ? 1 : 0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
