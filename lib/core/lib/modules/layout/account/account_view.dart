import 'package:flutter/material.dart';
import 'package:retail_store/core/lib/modules/widgets/profile_item.dart';

import '../../../../config/gen/assets.gen.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../routes/app_routes_name.dart';

class AccountView extends StatefulWidget {
  const AccountView({super.key});

  @override
  State<AccountView> createState() => _AccountViewState();

}

class _AccountViewState extends State<AccountView> {
 bool isOn =true;
  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Profile",style: theme.textTheme.headlineSmall?.copyWith(color: AppColors.orange ,fontWeight: FontWeight.w700),),

      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ProfileItem(icon: Assets.icons.user, title: "Edit Profile",trailing:Icon(Icons.arrow_forward_ios_rounded,  color: AppColors.brown,),),
            ProfileItem(icon: Assets.icons.key, title: "Change Password",trailing: Icon(Icons.arrow_forward_ios_rounded,  color: AppColors.brown,),),
            ProfileItem(icon: Assets.icons.card, title: "My Cards",trailing: Icon(Icons.arrow_forward_ios_rounded , color: AppColors.brown,),),


            Padding(
              padding: const EdgeInsets.all(16),
              child: Text("App Settings",style: theme.textTheme.headlineSmall?.copyWith(color: AppColors.orange ,fontWeight: FontWeight.w700)),
            ),

                ProfileItem(icon: Assets.icons.bell, title: "Notifications",trailing: Switch(
                  value: isOn,
                  activeTrackColor: AppColors.orange,
                  inactiveTrackColor: AppColors.gray,
                  onChanged: (value) {
                    setState(() {
                      isOn=value;
                    });
                  },

            )),
            ProfileItem(
                icon: Assets.icons.language,
                title: "Language",
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("English" ,style: theme.textTheme.bodyLarge,),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward_ios_rounded,  color: AppColors.brown,),
                ],
              ),
            ),

            ProfileItem(icon: Assets.icons.logout, title: "Logout",),


          ],
        ),
      ),

    );
  }
}
