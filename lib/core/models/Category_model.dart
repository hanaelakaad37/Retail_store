import 'package:flutter/material.dart';
import 'package:retail_store/core/config/theme/app_colors.dart';

import '../config/gen/assets.gen.dart';

class CategoryModel {
  final AssetGenImage image;
  final Color color ;
  final String title;

  CategoryModel({
    required this.title,
    required this.image,
    required this.color
});
}

List<CategoryModel> Categories=[
  CategoryModel(title: "Fruits", image: Assets.images.fruits, color: AppColors.fruitsColor),
  CategoryModel(title: "Vegetables", image: Assets.images.vegetables, color: AppColors.vegetablesColor),
  CategoryModel(title: "Meet", image: Assets.images.meet, color: AppColors.meetColor),


  CategoryModel(title: "Fish", image: Assets.images.fish, color: AppColors.fishColor),
  CategoryModel(title: "Sea food", image: Assets.images.seafood, color: AppColors.seafoodColor),
  CategoryModel(title: "Juice", image: Assets.images.juice, color: AppColors.juiceColor),


  CategoryModel(title: "Egg & Milk", image: Assets.images.eggMilk, color: AppColors.eggColor),
  CategoryModel(title: "Ice cream", image: Assets.images.iceCream, color: AppColors.icecreamColor),
  CategoryModel(title: "Cake", image: Assets.images.cake, color: AppColors.cakeColor),

  CategoryModel(title: "Drink", image: Assets.images.drink, color: AppColors.drinkColor),
  CategoryModel(title: "HandWash", image: Assets.images.handWash, color: AppColors.handwashColor),
  CategoryModel(title: "Candy", image: Assets.images.candy, color: AppColors.candyColor),

  
  
  
];

