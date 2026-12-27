import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/injection.dart';
import 'presentation/news/view/news_page.dart';
import 'presentation/news/viewmodel/news_bloc.dart';

void main() {
  setupDependencies();
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      home: BlocProvider(
        create: (_) => getIt<NewsBloc>()..add(const NewsRequested()),
        child: const NewsPage(),
      ),
    );
  }
}
