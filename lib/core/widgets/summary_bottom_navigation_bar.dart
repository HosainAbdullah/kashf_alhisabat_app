import 'package:flutter/material.dart';
import 'package:kashf_alhisabat_app/constants/size/size_config.dart';
import 'package:kashf_alhisabat_app/constants/theme/app_theme.dart';

class SummaryBottomNavigationBar extends StatelessWidget {
  final double totalOut;
  final double totalIn;
  final double balance;

  const SummaryBottomNavigationBar({
    super.key,
    required this.totalOut,
    required this.totalIn,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getScreenHeight(60),
      padding: SizeConfig.defaultPadding(size: 5),
      decoration: BoxDecoration(
        color: context.colors.primaryColor.withAlpha(230),
        borderRadius: BorderRadius.circular(SizeConfig.defaultRadius(size: 5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            style: IconButton.styleFrom(
              minimumSize: Size(getScreenWidth(70), getScreenHeight(50)),
            ),
            onPressed: () {},
            icon: Icon(
              Icons.add_circle_outlined,
              color: context.colors.background,
              size: getFontSize(30),
            ),
          ),
          SizedBox(
            width: getScreenWidth(260),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SizedBox(
                      width: getScreenWidth(130),
                      child: Text(
                        'علية : $totalOut',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: context.colors.background),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(
                      width: getScreenWidth(130),
                      child: Text(
                        'لة : $totalIn',
                        textAlign: TextAlign.end,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: context.colors.background),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                Text(
                  'الرصيد علية : $balance محلي',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
