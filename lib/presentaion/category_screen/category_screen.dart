import 'package:flutter/material.dart';
import 'package:test2/core/extentions/context_extentions.dart';
import 'package:test2/presentaion/category_details/category_view.dart';
import '../../data/models/category_model.dart';
import '../../l10n/app_localizations.dart';

typedef OnCategoryClick = void Function(CategoryModel category);

class CategoryScreen extends StatelessWidget {
  OnCategoryClick? onCategoryClick;

  CategoryScreen(this.onCategoryClick, {super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text(
              l10n.goodMorningHereIsSomeNewsForYou,
              style: context.fonts.titleLarge,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                final category = CategoryModel.categories[index];
                return InkWell(
                  onTap: () {
                    onCategoryClick!(category);
                  },
                  child: CategoryView(category: category, index: index),
                );
              },
              itemCount: CategoryModel.categories.length,
            ),
          ),
        ],
      ),
    );
  }
}
