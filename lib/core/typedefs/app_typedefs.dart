import 'package:news_app/news_app.dart';

typedef PagedValueScrollViewLoadMoreErrorBuilder =
    Widget Function(BuildContext context, String error);

typedef PagedValueScrollViewIndexedWidgetBuilder<T> =
    Widget Function(BuildContext context, List<T> values, int index);

typedef PagedValueListenableBuilder<Key, Value> =
    ValueListenableBuilder<PagedValue<Key, Value>>;

typedef DataMap = Map<String, dynamic>;

typedef ResultFuture<T> = Future<Either<Failure, T>>;

typedef FetchPage<T> = Future<List<T>> Function(int page, int limit);

typedef PagedItemBuilder<T> =
    Widget Function(BuildContext context, List<T> items, int index);

typedef LoadMoreErrorBuilder =
    Widget Function(BuildContext context, String error);
