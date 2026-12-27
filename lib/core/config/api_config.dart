abstract final class ApiConfig {
  static const host = 'newsapi.org';

  /// Override with: flutter run --dart-define=NEWS_API_KEY=your_key
  static const apiKey = String.fromEnvironment(
    'NEWS_API_KEY',
    defaultValue: 'c8dae9389a1e4880a537d6f2bff9f1e5',
  );
}
