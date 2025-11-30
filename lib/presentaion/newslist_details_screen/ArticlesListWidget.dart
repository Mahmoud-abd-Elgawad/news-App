import 'package:flutter/material.dart';
import 'package:test2/presentaion/newslist_details_screen/widgets/NewsCard.dart';
import '../../api/model/resonse/articles/Articles.dart';

class ArticlesListWidget extends StatelessWidget {
  List<Article> articles;

  ArticlesListWidget(this.articles, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        var article = articles[index];
        return NewsCard(articleModel: article);
      },
      itemCount: articles.length,
    );
  }
}
