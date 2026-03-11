import 'package:news_app/news_app.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'paged_state.dart';

part 'paged_cubit.freezed.dart';

class PagedCubit<T> extends Cubit<PagedState<T>> {
  PagedCubit(this._fetchPage, {this.limit = 20})
    : super(const PagedState.initial());

  final FetchPage<T> _fetchPage;
  final int limit;

  int _currentPage = 1;
  bool _hasMore = true;
  bool _isLoading = false;
  final List<T> _items = [];

  Future<void> fetchFirstPage() async {
    if (_isLoading) return;
    _isLoading = true;

    emit(const PagedState.loading(items: [], isFirstFetch: true));
    try {
      final newItems = await _fetchPage(1, limit);
      _items
        ..clear()
        ..addAll(newItems);

      _hasMore = newItems.length == limit;
      _currentPage = 1;

      emit(
        PagedState.success(items: List.unmodifiable(_items), hasMore: _hasMore),
      );
    } catch (e) {
      emit(PagedState.failure(error: e.toString(), items: []));
    }
    _isLoading = false;
  }

  Future<void> fetchNextPage() async {
    if (_isLoading || !_hasMore) return;
    _isLoading = true;

    emit(PagedState.loading(items: _items, isFirstFetch: false));
    try {
      final newItems = await _fetchPage(_currentPage + 1, limit);
      _items.addAll(newItems);

      _hasMore = newItems.length == limit;
      _currentPage++;

      emit(
        PagedState.success(items: List.unmodifiable(_items), hasMore: _hasMore),
      );
    } catch (e) {
      emit(
        PagedState.failure(
          error: e.toString(),
          items: _items,
          hasMore: _hasMore,
        ),
      );
    }
    _isLoading = false;
  }

  Future<void> refresh() async {
    _currentPage = 1;
    _hasMore = true;
    await fetchFirstPage();
  }
}
