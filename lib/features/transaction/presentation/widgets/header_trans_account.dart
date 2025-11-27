import 'package:flutter/material.dart';
import 'package:kashf_alhisabat_app/constants/size/size_config.dart';
import 'package:kashf_alhisabat_app/constants/theme/app_theme.dart';

class HeaderTransAccount extends StatelessWidget {
  const HeaderTransAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: getScreenHeight(125),
      padding: SizeConfig.defaultPadding(size: 5),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colors.iconDefault,
          width: getFontSize(1.5),
        ),
        borderRadius: BorderRadius.circular(SizeConfig.defaultRadius(size: 5)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: getScreenWidth(250),
                child: Column(
                  spacing: getScreenHeight(8),
                  children: [
                    Text(
                      'محمد أحمد حسام الدين',
                      style: Theme.of(context).textTheme.labelMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '777777777777',
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.edit_note_sharp,
                  color: context.colors.primaryColor,
                  size: getFontSize(40),
                ),
              ),
            ],
          ),
          SizedBox(height: getScreenHeight(10)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: SizeConfig.symmetricPadding(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(color: context.colors.primaryColor),
                child: Text(
                  'خيارات اضافية',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: context.colors.bgPrimaryColor,
                  ),
                ),
              ),
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: context.colors.primaryColor.withAlpha(60),
                ),
                onPressed: () {},
                icon: Icon(Icons.more_vert_sharp, size: getFontSize(20)),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.import_export_sharp, size: getFontSize(25)),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.wallet, size: getFontSize(25)),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.local_printshop_rounded,
                  size: getFontSize(25),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.access_alarm, size: getFontSize(25)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
