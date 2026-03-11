/// system path
library;

export 'package:flutter/material.dart';
export 'package:flutter_bloc/flutter_bloc.dart';
export 'package:get_it/get_it.dart';

/// core path
export 'core/paged_value_notifier/paged_value_notifier.dart';
export 'core/typedefs/app_typedefs.dart';
export 'core/constants/api_constants.dart';
export 'core/services/app_assistants.dart';
export 'core/network/dio_config/dio_config.dart';
export 'core/dependency_injection/service_locator.dart';
export 'core/errors/app_exception.dart';
export 'core/errors/failure.dart';
export 'core/utils/either.dart';
export 'core/usecase/usecase.dart';

/// features path
export 'feature/home/presentation/pages/home_page.dart';
export 'feature/home/data/models/news_model/news_model.dart';
export 'feature/home/data/models/source_model/source_model.dart';
export 'feature/home/domain/repository/news_repository.dart';
export 'feature/home/data/models/get_news_response/get_news_response.dart';
export 'feature/home/data/repository/news_repository_impl.dart';
export 'feature/home/domain/usecases/fetch_first_page_news.dart';
