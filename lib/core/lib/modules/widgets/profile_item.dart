import 'package:flutter/material.dart';

import '../../../config/gen/assets.gen.dart';
import '../../../config/theme/app_colors.dart';
class ProfileItem extends StatefulWidget {
  final SvgGenImage icon;
  final String title;
  final Widget? trailing;
  const ProfileItem({super.key,required this.icon,required this.title, this.trailing});

  @override
  State<ProfileItem> createState() => _ProfileItemState();
}

class _ProfileItemState extends State<ProfileItem> {
  @override
  Widget build(BuildContext context) {
    final theme=Theme.of(context);
    return ListTile(
      leading:widget.icon.svg(),
      title: Text(widget.title
        ,style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700), ),
      trailing: widget.trailing
    );
  }
}
