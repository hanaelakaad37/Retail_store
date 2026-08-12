import 'package:flutter/material.dart';
import 'package:retail_store/core/lib/modules/layout/explore/explore_view.dart';
import 'package:retail_store/core/lib/modules/layout/home/home_screen.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../config/theme/app_colors.dart';
import 'account/account_view.dart';
import 'chat/cart_view.dart';

import 'order/order_view.dart';
class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  final List<Widget> _pages=[
    HomeScreen(),
    ExploreView(),
    CartView(),
    OrderView(),
    AccountView()

  ];
  int _selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: _pages[_selectedIndex],

      bottomNavigationBar:  ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          child: BottomNavigationBar(
              backgroundColor: AppColors.bottomNavigationBarColor ,
              type: BottomNavigationBarType.fixed,
              currentIndex: _selectedIndex,
              selectedItemColor: AppColors.orange,
              unselectedItemColor: AppColors.brown,
              showSelectedLabels: true,
              showUnselectedLabels: true,


              onTap: (index){
                setState(() {
                  _selectedIndex=index;
                });
              },
              items: [
                BottomNavigationBarItem(

                    activeIcon: Assets.icons.activeHome.svg(),
                    icon:Assets.icons.home.svg() ,
                    label:"Shop" ),

                BottomNavigationBarItem(
                    activeIcon: Assets.icons.activeExplore.svg(),
                    icon:Assets.icons.explore.svg()
                    ,label:"Explore" ),

                BottomNavigationBarItem(
                    activeIcon: Assets.icons.activeCart.svg(),
                    icon:Assets.icons.cart.svg()
                    ,label:"Cart" ),

                BottomNavigationBarItem(
                    activeIcon: Assets.icons.order.svg(
                      colorFilter: ColorFilter.mode(
                      AppColors.orange,
                      BlendMode.srcIn,
                    ),),
                    icon:Assets.icons.order.svg(colorFilter: ColorFilter.mode(
                      AppColors.brown,
                      BlendMode.srcIn,
                    ),)
                    ,label:"Orders" ),

                BottomNavigationBarItem(
                    activeIcon: Assets.icons.activeUser.svg(),
                    icon:Assets.icons.user.svg()
                    ,label:"Account" ),
              ]),
        ),

    );
  }
}
