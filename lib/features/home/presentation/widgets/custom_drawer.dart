import 'package:flutter/material.dart';
import 'package:kashf_alhisabat_app/constants/size/size_config.dart';
import 'package:kashf_alhisabat_app/constants/theme/app_theme.dart';
import 'package:kashf_alhisabat_app/features/home/presentation/widgets/bottom_user_info.dart';
import 'package:kashf_alhisabat_app/features/home/presentation/widgets/custom_list_tile.dart';
import 'package:kashf_alhisabat_app/features/home/presentation/widgets/header.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  bool _isCollapsed = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: AnimatedContainer(
        curve: Curves.easeInOutCubic,
        duration: const Duration(milliseconds: 500),
        width: _isCollapsed ? getScreenWidth(300) : getScreenWidth(100),
        margin: SizeConfig.onlyPadding(left: 0, right: 0, top: 10, bottom: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(SizeConfig.defaultRadius(size: 10)),
            topLeft: Radius.circular(SizeConfig.defaultRadius(size: 10)),
          ),
          color: context.colors.primaryColor,
        ),
        child: Padding(
          padding: SizeConfig.horizontalPadding(size: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomDrawerHeader(isColapsed: _isCollapsed),
              if (!_isCollapsed)
                Container(
                  height: getScreenHeight(20),
                  decoration: BoxDecoration(
                    color: context.colors.background.withAlpha(90),
                    borderRadius: BorderRadius.circular(
                      SizeConfig.defaultRadius(size: 5),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "كشف الحسابات",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: context.colors.background,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              if (_isCollapsed)
                Container(
                  height: getScreenHeight(20),
                  decoration: BoxDecoration(
                    color: context.colors.background.withAlpha(90),
                    borderRadius: BorderRadius.circular(
                      SizeConfig.defaultRadius(size: 5),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "جميع الحقوق محفوظة لحسين عبدالله",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: context.colors.background,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              SizedBox(height: getScreenHeight(10)),
              BottomUserInfo(isCollapsed: _isCollapsed),
              SizedBox(height: getScreenHeight(10)),
              Divider(color: context.colors.background),
              Expanded(
                child: ListView(
                  children: [
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.home,
                      title: 'الصفحة الرئيسية',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.person,
                      title: 'الملف الشخصي',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.settings,
                      title: 'إعدادات المستندات',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.filter_list,
                      title: 'ترتيب التصنيفات',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.category,
                      title: 'التصنيفات',
                      infoCount: 8,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.currency_exchange_rounded,
                      title: 'العملات',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.receipt_long,
                      title: 'تصدير واسترجاع البيانات للهاتف',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.receipt_long,
                      title: 'تصدير واسترجاع من جوجل درايف',
                      infoCount: 0,
                    ),
                    Divider(color: context.colors.background),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.notifications,
                      title: 'الاشعارات',
                      infoCount: 2,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.settings,
                      title: 'الاعدادات',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.password,
                      title: 'أعادة تعيين كلمة السر',
                      infoCount: 0,
                    ),
                    Divider(color: context.colors.background),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.verified_user,
                      title: 'تفعيل التطبيق',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.help,
                      title: 'مركز المساعدة',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.phone_in_talk_rounded,
                      title: 'معلومات التواصل',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.account_box_outlined,
                      title: 'حول التطبيق',
                      infoCount: 0,
                    ),
                    CustomListTile(
                      isCollapsed: _isCollapsed,
                      icon: Icons.share,
                      title: 'مشاركة التطبيق',
                      infoCount: 0,
                    ),
                  ],
                ),
              ),
              Align(
                alignment:
                    _isCollapsed
                        ? Alignment.bottomLeft
                        : Alignment.bottomCenter,
                child: IconButton(
                  splashColor: Colors.transparent,
                  icon: Icon(
                    _isCollapsed
                        ? Icons.arrow_back_ios
                        : Icons.arrow_forward_ios,
                    color: context.colors.bgPrimaryColor,
                    size: getFontSize(13),
                  ),
                  onPressed: () {
                    setState(() {
                      _isCollapsed = !_isCollapsed;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
