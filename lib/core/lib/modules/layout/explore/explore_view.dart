import 'package:flutter/material.dart';
import 'package:retail_store/core/config/theme/app_colors.dart';
import 'package:retail_store/core/lib/modules/widgets/category_card.dart';
import 'package:retail_store/core/models/Category_model.dart';

import '../../../../config/gen/assets.gen.dart';
class ExploreView extends StatelessWidget {

  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title:  Text("Categories",style: theme.textTheme.headlineSmall?.copyWith(color: AppColors.orange,fontWeight: FontWeight.w700),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            TextField(
              cursorColor: AppColors.orange,

              decoration: InputDecoration(
                hint: Row(
                  children: [
                    Assets.icons.search.svg(),
                    SizedBox(width: 10,),
                    Text("Search" ,style: theme.textTheme.bodyLarge,),

                  ],
                ),
                filled: true,
                fillColor:AppColors.gray,
                border: OutlineInputBorder(
                    borderRadius:BorderRadius.circular(16),
                    borderSide:BorderSide(color:AppColors.gray) ),
                enabledBorder: OutlineInputBorder(
                    borderRadius:BorderRadius.circular(16),
                    borderSide:BorderSide(color:AppColors.gray) ),

                focusedBorder:  OutlineInputBorder(
                    borderRadius:BorderRadius.circular(16),
                    borderSide:BorderSide(color:AppColors.gray) ),
              ),


            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: GridView.builder(
                  itemCount: Categories.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount:3,
                      crossAxisSpacing: 32,
                      mainAxisSpacing: 30,
                      childAspectRatio: 0.65
                    ),
                    itemBuilder: (context,index){
                      return CategoryCard(categoryModel: Categories[index]);
                    }
                ),
              ),
            )]
        ),
      ),
    );
  }
}
