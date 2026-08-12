import 'package:flutter/material.dart';

import '../../../models/Category_model.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel categoryModel;
  const CategoryCard({super.key, required this.categoryModel});

  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return Column(
      spacing: 10,

      children:[
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50)
          ),
          child:    CircleAvatar(
            backgroundColor: categoryModel.color,
            child:categoryModel.image.image(),
          ),
        ),
        Text(categoryModel.title ,style:theme.textTheme.bodyLarge ,)

      ],
    );
  }
}
