import 'package:news_app/news_app.dart';

abstract class UsecaseWithParams<Type, Params> {
  const UsecaseWithParams();

  ResultFuture<Type> call({Params? params});
}

abstract class UsecaseWithOutParams<Type> {
  const UsecaseWithOutParams();

  ResultFuture<Type> call();
}
