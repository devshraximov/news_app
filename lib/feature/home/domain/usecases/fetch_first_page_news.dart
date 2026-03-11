import 'package:news_app/news_app.dart';

class FetchFirstPageUsecase
    implements UsecaseWithParams<GetNewsResponse, DataMap> {
  const FetchFirstPageUsecase(this._repository);

  final NewsRepository _repository;

  @override
  ResultFuture<GetNewsResponse> call({DataMap? params}) async {
    return await _repository.getNews(
      page: params?['page'],
      query: params?['query'],
      limit: params?['limit'],
    );
  }
}
