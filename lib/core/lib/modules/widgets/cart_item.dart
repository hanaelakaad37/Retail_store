import 'package:flutter/material.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../config/theme/app_colors.dart';
import '../../../models/item_model.dart';
class CartItem extends StatefulWidget {
  final ItemModel itemModel;
  const CartItem({super.key,required this.itemModel});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  int counter =0;
  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Dismissible(
        key: UniqueKey(),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: EdgeInsets.all(16),
          color: Colors.red,
          child: Assets.icons.trash.svg(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

                Container(
                  width: 56,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0x40000000),
                        offset: const Offset(0, 8),
                        blurRadius: 12,
                        spreadRadius: 0,
                      )
                    ],
                  ),
                  child: CircleAvatar(
                    backgroundColor: Colors.transparent,
                    child: widget.itemModel.image.image(),
                  ),
                ),

              Column(
                spacing: 12,
                children: [
                  Text(widget.itemModel.itemName,style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),),
                  Container(
                    width: 110,
                    height: 30,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: AppColors.gray,
                        border: Border.all(color: AppColors.brown.withValues(alpha: 0.2))

                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap:(){
                             setState(() {
                               counter++;
                             });
                  },
                          child: CircleAvatar(
                            backgroundColor: AppColors.white,
                            radius: 10,
                            child: Icon(Icons.add ,color: AppColors.brown,size: 20,),
                          ),
                        ),
                        Text("$counter",style: theme.textTheme.titleMedium,),
                        GestureDetector(
                          onTap:(){
                            setState(() {
                             if(counter>0){
                               counter--;
                             }
                            });
                          },
                          child: CircleAvatar(
                            backgroundColor: AppColors.white,

                            radius: 10,
                            child: Icon(Icons.minimize ,color: AppColors.brown,size: 20,),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),

                  Text(widget.itemModel.price,style: theme.textTheme.titleMedium,),





          ],
        ),
      ),
    );
  }
}
