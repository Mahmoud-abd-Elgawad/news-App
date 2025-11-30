import 'package:flutter/material.dart';
import 'package:test2/data/models/category_model.dart';
import '../../l10n/app_localizations.dart';
import '../Search_Screen/search_screen.dart';
import '../Search_Screen/search_view.dart';
import '../category_details/category_details_view.dart';
import '../category_screen/category_screen.dart';
import '../common/widgets/custom_scafold.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/homeScreen";
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
CategoryModel? categoryModel;

@override
Widget build(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  final languageCode = Localizations
      .localeOf(context)
      .languageCode;
  final categoryName =
      (languageCode == 'ar' ? categoryModel?.catNameAr : categoryModel?.catNameEn) ??
          "";

  return CustomScaffold(
    onHomeClick,
    actions: categoryModel == null
        ? null
        : IconButton(
      onPressed: () {
        Navigator.pushReplacementNamed(context, SearchView.routeName);
      },
      icon: Icon(Icons.search_outlined, size: 30,),
    ),
    title: categoryModel == null ? l10n.home : categoryName,
    body: categoryModel == null
        ? CategoryScreen(onCategoryClick)
        : CategoryDetailsView(category: categoryModel),
  );
}

void onCategoryClick(CategoryModel category) {
  setState(() {
    this.categoryModel = category;
  });
}

void onHomeClick() {
  setState(() {
    categoryModel = null;
  });
}
}
