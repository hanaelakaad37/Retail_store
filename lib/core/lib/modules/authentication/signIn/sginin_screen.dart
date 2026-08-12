import 'package:flutter/material.dart';
import 'package:retail_store/core/config/theme/app_colors.dart';

import '../../../../config/gen/assets.gen.dart';
import '../../../../routes/app_routes_name.dart';
class SginInScreen extends StatelessWidget {
  const SginInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: GestureDetector(
          onTap:()=> Navigator.pushReplacementNamed(context,AppRoutesName.welcomeRoute),
          child: Icon(Icons.arrow_back_ios,color: AppColors.orange,),
        ),
        title: Text("Sign In",style: theme.textTheme.headlineSmall?.copyWith(color: AppColors.orange),),

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            spacing: 16,
            children: [
              Assets.images.signIn.image(),
              Text("Enter your Email and password to access your account",style: theme.textTheme.titleMedium,),
              Form(
                  child: Column(
                    spacing: 16,
                    children: [
                      TextFormField(
                        decoration:InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColors.gray,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColors.orange,
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.red,
                              ),
                            ),
                            border: InputBorder.none,
                          hintText: "Email",
                            hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.hintColor),
                            fillColor: AppColors.gray,
                            filled: true
                        ) ,),

                      TextFormField(

                        decoration:InputDecoration(
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColors.gray,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppColors.orange,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.red,
                                ),
                              ),
                            border: InputBorder.none,
                          hintText: "Password",
                          hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.hintColor),
                          fillColor: AppColors.gray,
                          filled: true,
                          suffixIcon: Icon(Icons.remove_red_eye_outlined,color: AppColors.orange,)
                        ) ,),

                    ],
                  )),
             Align(
               alignment: Alignment.centerRight,
               child:Text("Forgot Password",style: theme.textTheme.labelLarge?.copyWith(color: AppColors.orange),),
             ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                    onPressed: (){Navigator.pushReplacementNamed(context, AppRoutesName.layoutRoute);},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.orange,
                    ),
                    child: Text("Sign in ",style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.white),)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don’t have an account? ",style: theme.textTheme.bodyLarge,),
                  GestureDetector(
                    onTap: ()=>Navigator.pushReplacementNamed(context, AppRoutesName.signUpRoute),
                      child: Text("Sign Up",style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.orange)))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
