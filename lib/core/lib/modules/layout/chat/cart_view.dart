import 'package:flutter/material.dart';
import 'package:retail_store/core/lib/modules/widgets/cart_item.dart';
import 'package:retail_store/core/lib/modules/widgets/item_card.dart';
import 'package:retail_store/core/models/item_model.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../routes/app_routes_name.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {

  int counter =0;
  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: GestureDetector(
          onTap:()=> Navigator.pushReplacementNamed(context,AppRoutesName.layoutRoute),
          child: Icon(Icons.arrow_back_ios,color: AppColors.orange,),
        ),
        title: Text("Cart",style: theme.textTheme.headlineSmall?.copyWith(color: AppColors.orange ,fontWeight: FontWeight.w700),),

      ),
      body: Column(
          children: [
            SizedBox(height: 24,),
             Expanded(
               child: ListView.separated(
                   itemBuilder: (context,index){
                   return  CartItem(itemModel:items[index]);
                   },
                   separatorBuilder: (context,index){
                     return Divider(thickness: 1,color: AppColors.gray ,height: 20,);
                   },
                   itemCount: items.length),
             ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.orange,
                    ),
                    child: Text("CheckOut",style: theme.textTheme.titleMedium?.copyWith(color: AppColors.white,fontWeight: FontWeight.w700),)),
              ),
            ),
            SizedBox(height: 20,)
          ],
        ),

    );
  }
}
