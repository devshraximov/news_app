import 'package:news_app/feature/home/presentation/cubit/news/news_cubit.dart';
import 'package:news_app/feature/home/presentation/services/news_pagination_controller.dart';
import 'package:news_app/news_app.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // Dio instance
  sl.registerSingleton<DioConfig>(DioConfig());
  final dio = sl<DioConfig>().getDio();

  /// repository instance
  sl.registerLazySingleton<NewsRepository>(() => NewsRepositoryImpl(dio));

  /// usecase instance
  sl.registerLazySingleton<FetchFirstPageUsecase>(
    () => FetchFirstPageUsecase(sl<NewsRepository>()),
  );

  /// service instance
  sl.registerLazySingleton<NewsPaginationController>(
    () => NewsPaginationController(),
  );

  /// Bloc/Cubit's instance
  sl.registerFactory<NewsCubit>(() => NewsCubit(sl<NewsRepository>()));
}
