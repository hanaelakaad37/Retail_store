import 'package:flutter/material.dart';
import 'package:retail_store/core/lib/modules/layout/order/widgets/history_view.dart';
import 'package:retail_store/core/lib/modules/layout/order/widgets/ongoing_view.dart';


import '../../../../config/theme/app_colors.dart';

class OrderView extends StatelessWidget {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Orders",style: theme.textTheme.headlineSmall?.copyWith(color: AppColors.orange ,fontWeight: FontWeight.w700),),
      ),
      body: Column(
        children: [

          DefaultTabController(
            length: 2,
            initialIndex:0,
            child: Expanded(
              child: Column(
                children: [
                  TabBar(
                   labelStyle: theme.textTheme.titleLarge,
                    labelColor: AppColors.orange,
                    unselectedLabelColor: AppColors.brown,
                    indicatorColor: AppColors.orange,


                    tabs: const [
                      Tab(text: "Ongoing",),
                      Tab(text: "History"),
                    ],
                  ),
                   Expanded(
                    child: TabBarView(
                      children: [
                        OngoingView(),
                        HistoryView()],
                    ),
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
