import 'package:flutter/material.dart';
import 'package:retail_store/core/config/theme/app_colors.dart';
import 'package:retail_store/core/lib/modules/widgets/category_card.dart';
import 'package:retail_store/core/lib/modules/widgets/item_card.dart';
import 'package:retail_store/core/models/Category_model.dart';
import 'package:retail_store/core/models/item_model.dart';
import 'package:retail_store/core/routes/app_routes_name.dart';

import '../../../../config/gen/assets.gen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key });

  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return Scaffold(
      body: SafeArea(child:
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Column(
               spacing: 8,
              children: [
                Assets.images.homeimg.image(),
                SizedBox(height: 8,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Categories",style: theme.textTheme.headlineSmall?.copyWith(fontSize: 22,fontWeight: FontWeight.w700), ),
                  Text("see all",style:theme.textTheme.titleMedium?.copyWith(color: AppColors.orange))

                  ],
                ),

                SizedBox(height: 16,),
               SizedBox(
                 height: 200,
                   child:
               ListView.separated(
                 scrollDirection: Axis.horizontal,
                   itemBuilder: (context,index){
                     return CategoryCard(categoryModel: Categories[index])  ;
                   },
                   separatorBuilder: (context,index){
                     return SizedBox(width:16,);
                   },
                   itemCount:Categories.length,)),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Popular deals",style: theme.textTheme.headlineSmall?.copyWith(fontSize: 22,fontWeight: FontWeight.w700), ),
                    GestureDetector(
                        onTap: (){},
                        child: Text("see all",style:theme.textTheme.titleMedium?.copyWith(color: AppColors.orange)))

                  ],
                ),

                 SizedBox(height: 16,),

                 SizedBox(
                   height: 200,

                 child: ListView.separated(
                   scrollDirection: Axis.horizontal,
                   itemBuilder: (context,index){
                     return ItemCard(itemModel: items[index]) ;
                   },
                   separatorBuilder: (context,index){
                     return SizedBox(width:16,);
                   },
                   itemCount:5,),
               ),
              ]),
           ),
      )
    );
  }
}
