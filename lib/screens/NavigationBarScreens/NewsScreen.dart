import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/NewsController.dart';


class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final newsController = Provider.of<NewsController>(context);

    return Scaffold(
      body: SafeArea(
        child: ListView.builder(
          itemCount: newsController.articles.length,
          itemBuilder: (context, index) {
            final article = newsController.articles[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                title: Text(article['title'] ?? ''),
                subtitle: Text(article['summary'] ?? ''),
                onTap: () {
                  newsController.openArticle(article);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
