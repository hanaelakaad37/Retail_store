import 'package:flutter/material.dart';
import 'package:retail_store/core/config/theme/app_colors.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../routes/app_routes_name.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return Scaffold(
      body:
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(

          spacing: 16,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Assets.images.welcome.image(),
            SizedBox(height: 16,),
            Text("Welcome to our app",style: theme.textTheme.titleLarge?.copyWith(letterSpacing: -0.17,),),
           Text("Shop online and get groceries\ndelivered from stores to your home\nin as fast as 1 hour ."
               ,style: theme.textTheme.bodyLarge
               ,textAlign: TextAlign.center,),

            SizedBox(height: 16,),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                  onPressed: ()=>Navigator.pushReplacementNamed(context, AppRoutesName.signUpRoute),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.orange,
                  ),
                  child: Text("Sign up ",style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.white),)),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(

                  onPressed: ()=>Navigator.pushReplacementNamed(context, AppRoutesName.signInRoute),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(30),),
                    side: BorderSide(color: AppColors.orange)

                  ),
                  child: Text("Sign in" ,style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.orange),)),
            ),

          ],
        ),
      ),);
  }
}
