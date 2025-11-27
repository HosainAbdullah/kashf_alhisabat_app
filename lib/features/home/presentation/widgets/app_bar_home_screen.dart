import 'package:flutter/material.dart';
import 'package:kashf_alhisabat_app/constants/size/size_config.dart';
import 'package:kashf_alhisabat_app/constants/theme/app_theme.dart';

class AppBarHomeScreen extends StatelessWidget implements PreferredSizeWidget {
  const AppBarHomeScreen({super.key, required this.getCurrentCategory});

  final String getCurrentCategory;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: Builder(
        builder: (context) {
          return Padding(
            padding: SizeConfig.defaultPadding(size: 6),
            child: IconButton(
              icon: Icon(
                Icons.menu,
                size: getFontSize(25),
                color: context.colors.bgPrimaryColor,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          );
        },
      ),
      title: Text(
        getCurrentCategory,
        style: Theme.of(context).textTheme.displayMedium?.copyWith(
          color: context.colors.bgPrimaryColor,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.search,
            size: getFontSize(25),
            color: context.colors.bgPrimaryColor,
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(
            Icons.filter_alt_rounded,
            size: getFontSize(25),
            color: context.colors.bgPrimaryColor,
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(
            Icons.picture_as_pdf,
            size: getFontSize(25),
            color: context.colors.bgPrimaryColor,
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(
            Icons.more_vert_sharp,
            size: getFontSize(25),
            color: context.colors.bgPrimaryColor,
          ),
          onPressed: () {},
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
