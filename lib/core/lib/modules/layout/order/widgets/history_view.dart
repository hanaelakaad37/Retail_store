import 'package:flutter/material.dart';
import 'package:retail_store/core/lib/modules/widgets/order_item.dart';
import 'package:retail_store/core/models/order_model.dart';


class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
    body: ListView.separated(
        itemBuilder: (context,index){
          return OrderItem(orderModel: orders[index]);
        },
        separatorBuilder: (context,index){
          return Divider();
        },
        itemCount: orders.length)
    );
  }
}
