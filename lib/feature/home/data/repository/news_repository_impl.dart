import 'dart:convert';

import 'package:dio/dio.dart';

import 'package:news_app/news_app.dart';

class NewsRepositoryImpl implements NewsRepository {
  const NewsRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  ResultFuture<GetNewsResponse> getNews({
    int page = 1,
    String? query,
    int limit = 20,
  }) async {
    final queryParams = {
      'q': query ?? 'all',
      'apiKey': ApiConstants.apiKey,
      'page': page,
      'pageSize': limit,
    };
    try {
      final response = await _dio.get(
        ApiConstants.everything,
        queryParameters: queryParams,
      );

      final statusCode = response.statusCode ?? -1;

      if (statusCode >= 200 && statusCode < 300) {
        setLogFunction(json.encode(response.data));
        return Right(GetNewsResponse.fromJson(response.data));
      } else {
        setLogFunction("${response.statusMessage}");
        return Left(
          AppFailure(
            message: "${response.statusMessage}",
            statusCode: statusCode,
            name: "Something went wrong",
          ),
        );
      }
    } catch (error) {
      setLogFunction(error.toString());
      return Left(
        AppFailure(
          message: error.toString(),
          statusCode: -1,
          name: "Something went wrong",
        ),
      );
    }
  }

  @override
  Future<List<NewsModel>> fetchNews(int page, int limit) async {
    final queryParams = {
      'q': 'all',
      'apiKey': ApiConstants.apiKey,
      'page': page,
      'pageSize': limit,
    };

    try {
      final response = await _dio.get(
        ApiConstants.everything,
        queryParameters: queryParams,
      );

      final statusCode = response.statusCode ?? -1;

      if (statusCode >= 200 && statusCode < 300) {
        setLogFunction(json.encode(response.data));
        final data = GetNewsResponse.fromJson(response.data);
        return data.articles ?? [];
      } else {
        setLogFunction("${response.statusMessage}");
        return [];
      }
    } catch (error) {
      setLogFunction(error.toString());
      return [];
    }
  }
}
