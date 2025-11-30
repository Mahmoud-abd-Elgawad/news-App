import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test2/core/extentions/DateFormatsExtentions.dart';
import '../../../api/model/resonse/articles/Articles.dart';
import '../../../core/app_color.dart';
import '../../../core/provider/theme_provider.dart';
import 'SelectedArticlePanel.dart';

class NewsCard extends StatelessWidget {
  Article articleModel;

  NewsCard ({super.key, required this.articleModel});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return InkWell(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: RoundedRectangleBorder(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          builder: (context) => SelectedArticlePanel(article: articleModel),
        );
      },
      child: Container(
        padding: EdgeInsets.all(8),
        margin: EdgeInsets.only(left: 16, right: 16, top: 16),
        width: 361,
        height: 322,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: BoxBorder.all(
            color: themeProvider.isDark ? AppColors.white : AppColors.black,
            width: 2,
          ),
        ),
        child: Column(
          spacing: 10,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child:
                (articleModel.urlToImage != null &&
                    articleModel.urlToImage!.isNotEmpty)
                    ? CachedNetworkImage(
                  imageUrl: articleModel.urlToImage!,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  progressIndicatorBuilder:
                      (context, url, downloadProgress) => Center(
                    child: SizedBox(
                      width: 30,
                      height: 30,
                      child: CircularProgressIndicator(
                        value: downloadProgress.progress,
                        strokeWidth: 2,
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => const Center(
                    child: Icon(
                      Icons.broken_image,
                      color: Colors.grey,
                      size: 40,
                    ),
                  ),
                )
                    : Container(
                  color: Colors.grey.shade300,
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.grey,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ),
            Text(
              articleModel.description ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'By : ${articleModel.author}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                Expanded(
                  child: Text(
                    articleModel.publishedAt?.formateArticlesDate() ?? " ",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
