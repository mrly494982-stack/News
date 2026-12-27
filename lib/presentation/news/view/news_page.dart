import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../viewmodel/news_bloc.dart';
import 'news_details_page.dart';
import 'widgets/article_card.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  Future<void> _refresh(BuildContext context) async {
    final event = NewsRefreshed();
    context.read<NewsBloc>().add(event);
    final error = await event.completer.future;
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('News app'),
        centerTitle: true,
      ),
      body: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) => switch (state) {
          NewsLoading() => const Center(child: CircularProgressIndicator()),
          NewsFailure(:final message) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () =>
                          context.read<NewsBloc>().add(const NewsRequested()),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          NewsLoaded(:final articles) => RefreshIndicator(
              onRefresh: () => _refresh(context),
              child: articles.isEmpty
                  ? ListView(
                      children: const [
                        Padding(
                          padding: EdgeInsets.all(48),
                          child: Center(child: Text('No news found')),
                        ),
                      ],
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: articles.length,
                      itemBuilder: (_, i) {
                        final article = articles[i];
                        return ArticleCard(
                          article: article,
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => NewsDetailsPage(article: article),
                            ),
                          ),
                        );
                      },
                    ),
            ),
        },
      ),
    );
  }
}
