import 'package:test2/core/app_assets.dart';


class CategoryModel {
  final String? image;
  final String? catNameEn;
  final String? catNameAr;
  final String? id;

  CategoryModel({
    required this.image,
    required this.catNameEn,
    required this.catNameAr,
    required this.id,
  });

  static List<CategoryModel> categories = [
    CategoryModel(
      image: AppAsset.general,
      catNameEn: 'General',
      catNameAr: 'عام',
      id: 'general',
    ),
    CategoryModel(
      image: AppAsset.busniess,
      catNameEn: 'Business',
      catNameAr: 'أعمال',
      id: 'business',
    ),
    CategoryModel(
      image: AppAsset.entertainment,
      catNameEn: 'Entertainment',
      catNameAr: 'ترفيه',
      id: 'entertainment',
    ),
    CategoryModel(
      image: AppAsset.helth,
      catNameEn: 'Health',
      catNameAr: 'صحه',
      id: 'health',
    ),
    CategoryModel(
      image: AppAsset.science,
      catNameEn: 'Science',
      catNameAr: 'علوم',
      id: 'science',
    ),
    CategoryModel(
      image: AppAsset.technology,
      catNameEn: 'Technology',
      catNameAr: 'تكنولوجيا',
      id: 'technology',
    ),
    CategoryModel(
      image: AppAsset.sport,
      catNameEn: 'Sports',
      catNameAr: 'رياضة',
      id: 'sports',
    ),
  ];
}
