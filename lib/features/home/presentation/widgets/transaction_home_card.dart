import 'package:flutter/material.dart';
import 'package:kashf_alhisabat_app/constants/size/size_config.dart';
import 'package:kashf_alhisabat_app/constants/theme/app_theme.dart';
import 'package:kashf_alhisabat_app/features/home/domain/transaction_home_entities.dart';

class TransactionHomeCard extends StatelessWidget {
  final TransactionHomeEntities transaction;
  final VoidCallback? onTap;

  const TransactionHomeCard({
    super.key,
    required this.transaction,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: SizeConfig.symmetricPadding(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            SizeConfig.defaultRadius(size: 5),
          ),
          border: Border.all(color: context.colors.borderDefault, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: getScreenWidth(170),
                  child: Text(
                    transaction.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Container(
                  width: getScreenWidth(60),
                  height: getScreenHeight(20),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: context.colors.primaryColor,
                    borderRadius: BorderRadius.circular(
                      SizeConfig.defaultRadius(size: 5),
                    ),
                  ),
                  child: Text(
                    transaction.totalOpration.toString(),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: context.colors.bgPrimaryColor,
                    ),
                  ),
                ),
                SizedBox(
                  width: getScreenWidth(90),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        transaction.balance.toString(),
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          color:
                              transaction.operationType == 1
                                  ? context.colors.successColor
                                  : context.colors.errorColor,
                        ),
                      ),
                      Icon(
                        transaction.operationType == 1
                            ? Icons.arrow_circle_up_rounded
                            : Icons.arrow_circle_down_rounded,
                        color:
                            transaction.operationType == 1
                                ? context.colors.successColor
                                : context.colors.errorColor,
                        size: getFontSize(30),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: getScreenHeight(12)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: context.colors.primaryColor.withAlpha(60),
                    minimumSize: Size(getScreenWidth(50), getScreenHeight(30)),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.add_circle_outlined, size: getFontSize(20)),
                ),
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: context.colors.primaryColor.withAlpha(60),
                    minimumSize: Size(getScreenWidth(50), getScreenHeight(30)),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.phone, size: getFontSize(20)),
                ),
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: context.colors.primaryColor.withAlpha(60),
                    minimumSize: Size(getScreenWidth(50), getScreenHeight(30)),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.wechat, size: getFontSize(20)),
                ),
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: context.colors.primaryColor.withAlpha(40),
                    minimumSize: Size(getScreenWidth(50), getScreenHeight(30)),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.sms_rounded, size: getFontSize(20)),
                ),
                SizedBox(
                  width: getScreenWidth(60),
                  child: Text(
                    transaction.timeAdd,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
