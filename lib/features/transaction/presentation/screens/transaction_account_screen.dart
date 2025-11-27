import 'package:flutter/material.dart';
import 'package:kashf_alhisabat_app/constants/size/size_config.dart';
import 'package:kashf_alhisabat_app/constants/theme/app_theme.dart';
import 'package:kashf_alhisabat_app/core/widgets/summary_bottom_navigation_bar.dart';
import 'package:kashf_alhisabat_app/features/transaction/data/data_source/tansaction_account_data.dart';
import 'package:kashf_alhisabat_app/features/transaction/presentation/widgets/header_trans_account.dart';

class TransactionAccountScreen extends StatelessWidget {
  const TransactionAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return Padding(
              padding: SizeConfig.defaultPadding(size: 6),
              child: IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_rounded,
                  size: getFontSize(13),
                  color: context.colors.bgPrimaryColor,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            );
          },
        ),
        title: Text(
          'محمد أحمد حسام الدين',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
      ),
      body: Padding(
        padding: SizeConfig.defaultPadding(size: 8),
        child: Column(
          children: [
            HeaderTransAccount(),
            SizedBox(height: getScreenHeight(8)),
            DisplayTitles(),
            SizedBox(height: getScreenHeight(8)),
            TransactionAccountListWidget(),
            SizedBox(height: getScreenHeight(3)),
            SummaryBottomNavigationBar(
              totalOut: 5000,
              totalIn: 12000,
              balance: 7000,
            ),
          ],
        ),
      ),
    );
  }
}

class TransactionAccountListWidget extends StatelessWidget {
  const TransactionAccountListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemCount: tansactionAccountData.length,
        separatorBuilder:
            (context, index) => SizedBox(height: getScreenHeight(5)),
        itemBuilder: (context, index) {
          return InkWell(
            splashColor: context.colors.primaryColor.withAlpha(60),
            highlightColor: context.colors.primaryColor.withAlpha(60),
            onTap: () {},
            child: IntrinsicHeight(
              child: Row(
                // crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Container(
                      // width: getScreenWidth(85),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        border: Border.all(
                          color: context.colors.primaryColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          "${tansactionAccountData[index].date}${tansactionAccountData[index].time}",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: getScreenWidth(3)),
                  Expanded(
                    child: Container(
                      // width: getScreenWidth(85),
                      decoration: BoxDecoration(
                        color:
                            tansactionAccountData[index].isPositive
                                ? context.colors.bgSuccessColor
                                : context.colors.bgErrorColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Center(
                        child: Text(
                          tansactionAccountData[index].amount,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: getScreenWidth(3)),
                  Expanded(
                    child: Container(
                      // width: getScreenWidth(90),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        border: Border.all(
                          color: context.colors.primaryColor,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          textAlign: TextAlign.center,
                          tansactionAccountData[index].description,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: getScreenWidth(3)),
                  Expanded(
                    child: Container(
                      // width: getScreenWidth(90),
                      decoration: BoxDecoration(
                        color:
                            tansactionAccountData[index].isPositive
                                ? context.colors.bgSuccessColor
                                : context.colors.bgErrorColor,
                        borderRadius: BorderRadius.circular(2),
                        // border: Border.all(color: context.colors.primaryColor, width: 1),
                      ),
                      child: Center(
                        child: Text(
                          tansactionAccountData[index].amount,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DisplayTitles extends StatelessWidget {
  const DisplayTitles({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: SizeConfig.symmetricPadding(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(color: context.colors.primaryColor),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                width: getScreenWidth(95),
                child: Center(
                  child: Text(
                    'التاريخ',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: context.colors.bgPrimaryColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              SizedBox(
                width: getScreenWidth(60),
                child: Center(
                  child: Text(
                    'المبلغ',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: context.colors.bgPrimaryColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              SizedBox(
                width: getScreenWidth(90),
                child: Center(
                  child: Text(
                    'التفاصيل',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: context.colors.bgPrimaryColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: getScreenWidth(90),
          padding: SizeConfig.symmetricPadding(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(color: context.colors.primaryColor),
          child: Center(
            child: Text(
              'الرصيد',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: context.colors.bgPrimaryColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
