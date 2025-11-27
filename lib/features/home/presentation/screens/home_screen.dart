import 'package:flutter/material.dart';
import 'package:kashf_alhisabat_app/constants/size/size_config.dart';
import 'package:kashf_alhisabat_app/constants/theme/app_theme.dart';
import 'package:kashf_alhisabat_app/core/widgets/buttons/primary_button_app.dart';
import 'package:kashf_alhisabat_app/features/home/data/transaction_home_data.dart';
import 'package:kashf_alhisabat_app/features/home/presentation/widgets/app_bar_home_screen.dart';
import 'package:kashf_alhisabat_app/features/home/presentation/widgets/custom_drawer.dart';
import 'package:kashf_alhisabat_app/core/widgets/summary_bottom_navigation_bar.dart';
import 'package:kashf_alhisabat_app/features/home/presentation/widgets/transaction_home_card.dart';
import 'package:kashf_alhisabat_app/features/transaction/presentation/screens/transaction_account_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;
  int _pageIndex = 0;

  final List<String> _Categorys = ["عام", "الموردين", "العملاء", "خاص"];

  String getCurrentCategory = "";

  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    getCurrentCategory = _Categorys[0];
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarHomeScreen(getCurrentCategory: getCurrentCategory),
      drawer: const CustomDrawer(),
      body: PageView.builder(
        physics: const BouncingScrollPhysics(),
        controller: _pageController,
        itemCount: _Categorys.length,
        onPageChanged: (value) {
          setState(() {
            _pageIndex = value;
            getCurrentCategory = _Categorys[_pageIndex];
          });
        },
        itemBuilder: (context, index) => BodyHomeScreen(),
      ),
    );
  }
}

class BodyHomeScreen extends StatelessWidget {
  const BodyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: SizeConfig.symmetricPadding(horizontal: 10, vertical: 10),

      child: Column(
        children: [
          CurrencyAndCountAccount(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PrimaryButtonApp(
                width: 175,
                text: 'الصندوق',
                onPressed: () {},
                height: 40,
              ),
              PrimaryButtonApp(
                width: 175,
                text: 'الحركة اليومية',
                onPressed: () {},
                height: 40,
              ),
            ],
          ),
          Container(
            width: double.infinity,
            padding: SizeConfig.symmetricPadding(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
              color: context.colors.primaryColor,
              borderRadius: BorderRadius.circular(
                SizeConfig.defaultRadius(size: 5),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextHeaderContentSize(
                  width: 170,
                  text: 'الاسم',
                  textAlign: TextAlign.start,
                ),
                TextHeaderContentSize(width: 65, text: 'العمليات'),
                TextHeaderContentSize(width: 95, text: 'الرصيد'),
              ],
            ),
          ),
          SizedBox(height: getScreenHeight(10)),

          // List Items
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: transactionHomeData.length,
              itemBuilder: (context, index) {
                final transaction = transactionHomeData[index];
                return Padding(
                  padding: SizeConfig.bottomPadding(size: 10),
                  child: TransactionHomeCard(
                    transaction: transaction,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TransactionAccountScreen(),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          SummaryBottomNavigationBar(
            totalOut: 5000,
            totalIn: 12000,
            balance: 7000,
          ),
        ],
      ),
    );
  }
}

class TextHeaderContentSize extends StatelessWidget {
  final String text;
  final double width;
  final TextAlign? textAlign;
  const TextHeaderContentSize({
    super.key,
    required this.text,
    required this.width,
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: getScreenWidth(width),
      child: Text(
        textAlign: textAlign,
        text,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: context.colors.bgPrimaryColor,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class CurrencyAndCountAccount extends StatelessWidget {
  const CurrencyAndCountAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: SizeConfig.symmetricPadding(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: context.colors.primaryColor,
        borderRadius: BorderRadius.circular(SizeConfig.defaultRadius(size: 5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: SizeConfig.symmetricPadding(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: context.colors.background,
              borderRadius: BorderRadius.circular(
                SizeConfig.defaultRadius(size: 5),
              ),
            ),
            child: Text(
              'العملة : محلي',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          Row(
            children: [
              Icon(Icons.bar_chart_rounded, color: context.colors.background),
              SizedBox(width: getScreenWidth(5)),
              Text(
                'عرض الرصيد',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: context.colors.background,
                ),
              ),
              SizedBox(width: getScreenWidth(5)),
              Icon(Icons.supervisor_account, color: context.colors.background),
              SizedBox(width: getScreenWidth(5)),
              Text(
                '(5)',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: context.colors.background,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
