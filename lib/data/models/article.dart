import 'package:equatable/equatable.dart';

class Article extends Equatable {
  const Article({
    required this.title,
    required this.url,
    required this.source,
    this.author,
    this.description,
    this.content,
    this.imageUrl,
    this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] as String? ?? 'Untitled',
      url: json['url'] as String? ?? '',
      source: (json['source'] as Map<String, dynamic>?)?['name'] as String? ??
          'Unknown',
      author: json['author'] as String?,
      description: json['description'] as String?,
      content: json['content'] as String?,
      imageUrl: json['urlToImage'] as String?,
      publishedAt: DateTime.tryParse(json['publishedAt'] as String? ?? ''),
    );
  }

  final String title;
  final String url;
  final String source;
  final String? author;
  final String? description;
  final String? content;
  final String? imageUrl;
  final DateTime? publishedAt;

  @override
  List<Object?> get props => [
        title,
        url,
        source,
        author,
        description,
        content,
        imageUrl,
        publishedAt,
      ];
}
