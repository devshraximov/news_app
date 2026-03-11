part of 'news_cubit.dart';

@freezed
class NewsState with _$NewsState {
  const factory NewsState({
    @Default([]) List<NewsModel> items,
    @Default(false) bool isLoading,
    @Default(false) bool hasMore,
    String? error,
  }) = _NewsState;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
