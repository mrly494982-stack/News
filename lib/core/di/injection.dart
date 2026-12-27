import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../../data/repositories/news_repository.dart';
import '../../data/services/news_api_service.dart';
import '../../presentation/news/viewmodel/news_bloc.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt
    ..registerLazySingleton<http.Client>(http.Client.new)
    ..registerLazySingleton(() => NewsApiService(getIt()))
    ..registerLazySingleton<NewsRepository>(() => NewsRepositoryImpl(getIt()))
    ..registerFactory(() => NewsBloc(getIt()));
}
