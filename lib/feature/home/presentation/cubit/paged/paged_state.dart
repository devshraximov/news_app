part of 'paged_cubit.dart';

@freezed
class PagedState<T> with _$PagedState<T> {
  const factory PagedState.initial() = _Initial<T>;

  const factory PagedState.loading({
    @Default([]) List<T> items,
    @Default(false) bool isFirstFetch,
  }) = _Loading<T>;

  const factory PagedState.success({
    required List<T> items,
    required bool hasMore,
    @Default(false) bool isRefreshing,
  }) = _Success<T>;

  const factory PagedState.failure({
    required String error,
    @Default([]) List<T> items,
    @Default(false) bool hasMore,
  }) = _Failure<T>;
}
