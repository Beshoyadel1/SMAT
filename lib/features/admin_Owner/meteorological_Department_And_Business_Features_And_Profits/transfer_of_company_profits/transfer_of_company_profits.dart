import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/appbar_dashboard_widget.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/backgroundDesktop.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_company_profits/screens/list_data_transfer_of_company_profits.dart';
import '../../../../../core/theming/assets.dart';
import '../../../../../core/utilies/map_of_all_app.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../core/language/language_constant.dart';


class TransferOfCompanyProfits extends StatelessWidget {
  const TransferOfCompanyProfits({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isMobile = size.width <= ValuesOfAllApp.mobileWidth;
    bool isTabletCustom = size.width > ValuesOfAllApp.mobileWidth && size.width <= ValuesOfAllApp.customTabWidth;
    bool isTab = size.width > ValuesOfAllApp.tabWidth;

    return Row(
      children: [
        if (!isMobile)
          const backgroundDesktop(
            imagePath: AppImageKeys.smat,
            color: AppColors.whiteColor,
          ),
        Expanded(
          flex: 3,
          child: Scaffold(
            backgroundColor: AppColors.scaffoldColor,
            appBar: AppbarDashboardWidget(
              title:AppLanguageKeys.companyProfits,
              imagePath: AppImageKeys.person_smat,
            ),
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                          child: ListDataTransferOfCompanyProfits()
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
