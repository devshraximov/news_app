import 'package:news_app/news_app.dart';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_news_response.freezed.dart';

part 'get_news_response.g.dart';

@freezed
class GetNewsResponse with _$GetNewsResponse {
  const factory GetNewsResponse({
    String? status,
    int? totalResults,
    List<NewsModel>? articles,
  }) = _GetNewsResponse;

  factory GetNewsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetNewsResponseFromJson(json);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
