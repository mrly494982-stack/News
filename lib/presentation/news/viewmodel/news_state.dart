part of 'news_bloc.dart';

sealed class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object?> get props => [];
}

final class NewsLoading extends NewsState {
  const NewsLoading();
}

final class NewsLoaded extends NewsState {
  const NewsLoaded(this.articles);
  final List<Article> articles;

  @override
  List<Object?> get props => [articles];
}

final class NewsFailure extends NewsState {
  const NewsFailure(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
