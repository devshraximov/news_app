import 'package:news_app/news_app.dart';

abstract class NewsRepository {
  ResultFuture<GetNewsResponse> getNews({int page, String? query, int limit});
  Future<List<NewsModel>> fetchNews(int page, int limit);
}
