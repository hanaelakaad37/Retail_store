import 'package:flutter/material.dart';
import 'package:retail_store/core/config/theme/app_colors.dart';
import 'package:retail_store/core/models/order_model.dart';

import '../../../config/gen/assets.gen.dart';
class OrderItem extends StatelessWidget {
  final OrderModel orderModel;
  const OrderItem({super.key
    ,required this.orderModel,

  });

  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    return ListTile(
      leading: Assets.icons.ordericon.svg(),
      title: Text(orderModel.orderId ,style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(orderModel.status, style: TextStyle(
            color: orderModel.status == "Delivered" ? Colors.green : Colors.red,
          ), ),
          Text(orderModel.orderDate ,style: theme.textTheme.labelLarge,)
        ],
      ),
      trailing: Text(orderModel.orderPrice,style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700,color: AppColors.orange),),

    );
  }
}
