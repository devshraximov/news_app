import 'package:news_app/news_app.dart';

class NewsPaginationController extends PagedValueNotifier<int, NewsModel> {
  NewsPaginationController({this.limit = 20})
    : super(const PagedValue.loading());

  final int limit;

  @override
  Future<void> doInitialLoad() async {
    try {
      final data = await sl<NewsRepository>().fetchNews(1, limit);

      final nextKey = data.length < limit ? null : 2;
      value = PagedValue(items: data, nextPageKey: nextKey);
    } catch (error) {
      value = PagedValue.error(error.toString());
    }
  }

  @override
  Future<void> loadMore(int page) async {
    final previousValue = value.asSuccess;
    final previousItems = previousValue.items;

    try {
      final data = await sl<NewsRepository>().fetchNews(page, limit);

      final newItems = previousItems + data;
      final nextKey = data.length < limit ? null : page + 1;

      value = PagedValue(items: newItems, nextPageKey: nextKey);
    } catch (error) {
      value = previousValue.copyWith(errorMessage: error.toString());
    }
  }
}
