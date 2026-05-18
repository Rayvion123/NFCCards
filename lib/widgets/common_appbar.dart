import 'package:flutter/material.dart';

import '../constants/color_constants.dart';
import '../helpers/extensions.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>? actions;
  final VoidCallback? onBackPress;
  final Color? backgroundColor;
  final bool centerTitle;

  const CommonAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.actions,
    this.onBackPress,
    this.backgroundColor,
    this.centerTitle = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title).regular(
        fontSize: 18,
        color: ColorConstants.color101828,
      ),
      backgroundColor: backgroundColor ?? ColorConstants.colorFFFFFF,
      elevation: 0,
      centerTitle: centerTitle,
      leadingWidth: 56,
      leading: showBackButton
          ? IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new,
          color: ColorConstants.color101828,
          size: 20,
        ),
        onPressed: onBackPress ?? () => Navigator.pop(context),
      )
          : null,
      actions: actions,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(
          color: ColorConstants.color4A5565.withValues(alpha: 0.1),
          height: 1.0,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}