import 'package:news_app/news_app.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'news_state.dart';

part 'news_cubit.freezed.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this.repo) : super(const NewsState());

  final NewsRepository repo;
  int _page = 1;

  Future<void> fetchFirst() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final data = await repo.fetchNews(1, 20);
      emit(
        state.copyWith(
          items: data,
          isLoading: false,
          hasMore: data.length == 20,
        ),
      );
      _page = 1;
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> fetchMore() async {
    if (!state.hasMore || state.isLoading) return;
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final data = await repo.fetchNews(_page + 1, 20);
      emit(
        state.copyWith(
          items: [...state.items, ...data],
          isLoading: false,
          hasMore: data.length == 20,
        ),
      );
      _page++;
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> refresh() => fetchFirst();
}
