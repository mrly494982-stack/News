import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/article.dart';
import '../../../data/repositories/news_repository.dart';

part 'news_event.dart';
part 'news_state.dart';

/// The ViewModel: turns UI events into UI state.
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc(this._repository) : super(const NewsLoading()) {
    on<NewsRequested>(_onRequested);
    on<NewsRefreshed>(_onRefreshed);
  }

  final NewsRepository _repository;

  Future<void> _onRequested(
    NewsRequested event,
    Emitter<NewsState> emit,
  ) async {
    emit(const NewsLoading());
    try {
      emit(NewsLoaded(await _repository.getTopHeadlines()));
    } catch (e) {
      emit(NewsFailure(e.toString()));
    }
  }

  Future<void> _onRefreshed(
    NewsRefreshed event,
    Emitter<NewsState> emit,
  ) async {
    try {
      emit(NewsLoaded(await _repository.getTopHeadlines()));
      event.completer.complete(null);
    } catch (e) {
      // Keep the current list on screen.
      event.completer.complete(e.toString());
    }
  }
}
