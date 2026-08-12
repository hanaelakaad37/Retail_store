import 'package:flutter/material.dart';

import '../../../../config/gen/assets.gen.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../routes/app_routes_name.dart';
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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
        title: Text("Sign Up",style: theme.textTheme.headlineSmall?.copyWith(color: AppColors.orange),),

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            spacing: 16,
            children: [
              Assets.images.signUp.image(),
              Text("Please enter your information to create an account.",style: theme.textTheme.titleMedium,),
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
                            hintText: "Confirm Password",
                            hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.hintColor),
                            fillColor: AppColors.gray,
                            filled: true,
                            suffixIcon: Icon(Icons.remove_red_eye_outlined,color: AppColors.orange,)
                        ) ,),

                    ],
                  )),
              SizedBox(height: 16,),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                    onPressed: (){Navigator.pushReplacementNamed(context, AppRoutesName.layoutRoute);},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.orange,
                    ),
                    child: Text("Sign up ",style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.white),)),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
