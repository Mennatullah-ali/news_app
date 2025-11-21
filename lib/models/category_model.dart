import 'package:news_app/core/resources/image_assets.dart';

class CategoryModel{
  String id;
  String title;
  String imagePath;

  CategoryModel({required this.id, required this.title, required this.imagePath});
  static List<CategoryModel> categories=[
    CategoryModel(id: "general", title: "General", imagePath: ImageAssets.generalDark),
    CategoryModel(id: "business", title: "Business", imagePath: ImageAssets.businessDark),
    CategoryModel(id: "entertainment", title: "Entertainment", imagePath: ImageAssets.entertainmentDark),
    CategoryModel(id: "health", title: "Health", imagePath: ImageAssets.healthDark),
    CategoryModel(id: "science", title: "Science", imagePath: ImageAssets.scienceDark),
    CategoryModel(id: "sports", title: "Sports", imagePath: ImageAssets.sportDark),
    CategoryModel(id: "technology", title: "Technology", imagePath: ImageAssets.technologyDark),
  ];
}