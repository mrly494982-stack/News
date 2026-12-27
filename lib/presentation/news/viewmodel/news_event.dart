part of 'news_bloc.dart';

sealed class NewsEvent {
  const NewsEvent();
}

final class NewsRequested extends NewsEvent {
  const NewsRequested();
}

final class NewsRefreshed extends NewsEvent {
  NewsRefreshed();

  /// Completes with null on success, or an error message.
  final completer = Completer<String?>();
}
