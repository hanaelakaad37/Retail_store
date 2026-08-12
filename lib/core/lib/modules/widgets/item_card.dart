import 'package:flutter/material.dart';
import 'package:retail_store/core/models/item_model.dart';

import '../../../config/theme/app_colors.dart';
class ItemCard extends StatelessWidget {
  final ItemModel itemModel ;
  const ItemCard({super.key,required this.itemModel});

  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return  Container(
      width: 150,
      height: 185,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child:Padding(
        padding: const EdgeInsets.all( 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: itemModel.image.image(width: 70,height: 75)),
            SizedBox(height: 16,),
            Text(itemModel.itemName,style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),),
            Text(itemModel.describe ?? "",style: theme.textTheme.labelLarge?.copyWith(fontSize: 12),),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(itemModel.price,style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700,color: AppColors.orange),),

                CircleAvatar(
                  backgroundColor: AppColors.green,
                  radius: 16,
                  child: Icon(Icons.add ,color: AppColors.white,),
                )
              ],
            )
          ],
        ),
      ) ,
    );
  }
}
