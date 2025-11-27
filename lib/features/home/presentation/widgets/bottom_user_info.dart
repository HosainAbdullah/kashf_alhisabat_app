import 'package:flutter/material.dart';
import 'package:kashf_alhisabat_app/constants/size/size_config.dart';
import 'package:kashf_alhisabat_app/constants/theme/app_theme.dart';

class BottomUserInfo extends StatelessWidget {
  final bool isCollapsed;

  const BottomUserInfo({super.key, required this.isCollapsed});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: isCollapsed ? getScreenHeight(65) : getScreenHeight(100),
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.colors.background.withAlpha(30),
        borderRadius: BorderRadius.circular(SizeConfig.defaultRadius(size: 10)),
      ),
      child:
          isCollapsed
              ? Padding(
                padding: SizeConfig.horizontalPadding(size: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Container(
                        width: getScreenWidth(40),
                        height: getScreenHeight(40),

                        decoration: BoxDecoration(
                          color: context.colors.background,
                          borderRadius: BorderRadius.circular(
                            SizeConfig.defaultRadius(size: 20),
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            SizeConfig.defaultRadius(size: 20),
                          ),
                          child: Image.network(
                            'https://t3.ftcdn.net/jpg/02/99/21/98/360_F_299219888_2E7GbJyosu0UwAzSGrpIxS0BrmnTCdo4.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: getScreenHeight(5),
                        children: [
                          SizedBox(
                            width: getScreenWidth(150),
                            child: Text(
                              'محمد صالح علي قاسم',
                              style: Theme.of(
                                context,
                              ).textTheme.titleLarge?.copyWith(
                                color: context.colors.bgPrimaryColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(
                            width: getScreenWidth(150),
                            child: Text(
                              'كود الاشتراك : 1234567890',
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(
                                color: context.colors.bgPrimaryColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.logout,
                          color: context.colors.bgPrimaryColor,
                          size: getFontSize(18),
                        ),
                      ),
                    ),
                  ],
                ),
              )
              : Padding(
                padding: SizeConfig.verticalPadding(size: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: getScreenHeight(10),
                  children: [
                    Expanded(
                      child: Container(
                        width: getScreenWidth(40),
                        height: getScreenHeight(40),
                        decoration: BoxDecoration(
                          color: context.colors.background,
                          borderRadius: BorderRadius.circular(
                            SizeConfig.defaultRadius(size: 20),
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            SizeConfig.defaultRadius(size: 20),
                          ),
                          child: Image.network(
                            'https://t3.ftcdn.net/jpg/02/99/21/98/360_F_299219888_2E7GbJyosu0UwAzSGrpIxS0BrmnTCdo4.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.logout,
                          color: context.colors.bgPrimaryColor,
                          size: getFontSize(18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
    );
  }
}
