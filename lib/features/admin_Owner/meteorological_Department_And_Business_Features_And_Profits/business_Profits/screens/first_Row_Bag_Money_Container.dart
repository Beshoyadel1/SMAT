import 'package:flutter/cupertino.dart';
import '../../../../../core/pages_widgets/general_widgets/navigate_to_page_widget.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_company_profits/transfer_of_company_profits.dart';
import '../../../../../core/utilies/map_of_all_app.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/container_image_text.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../core/language/language_constant.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/Row_bag_money_with_text.dart';

class FirstRowBagMoneyContainer extends StatelessWidget {
  const FirstRowBagMoneyContainer({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isTabletCustom = size.width <= ValuesOfAllApp.customTabWidth;
    return isTabletCustom?
    Column(
      spacing: 20,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RowBagMoneyWithText(
              text:AppLanguageKeys.totalCompanyBalances,
              subText:'1000 ريال',
              color: AppColors.greyColor,
            ),
            RowBagMoneyWithText(
              text:AppLanguageKeys.managementCommission,
              subText:'1000 ريال',
              color: AppColors.purpleColor,
            ),
            RowBagMoneyWithText(
              text:AppLanguageKeys.companyProfits,
              subText:'1000 ريال',
              color: AppColors.cyanColor,
            ),
          ],
        ),
        ContainerImageText(
            text: AppLanguageKeys.transferCompanyProfits,
            onTap: (){
              Navigator.of(context).push(
                NavigateToPageWidget(
                    TransferOfCompanyProfits()),
              );
            },
        )
      ],
    )
        :
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RowBagMoneyWithText(
          text:AppLanguageKeys.totalCompanyBalances,
          subText:'1000 ريال',
          color: AppColors.greyColor,
        ),
        RowBagMoneyWithText(
          text:AppLanguageKeys.managementCommission,
          subText:'1000 ريال',
          color: AppColors.purpleColor,
        ),
        RowBagMoneyWithText(
          text:AppLanguageKeys.companyProfits,
          subText:'1000 ريال',
          color: AppColors.cyanColor,
        ),
        ContainerImageText(
            text: AppLanguageKeys.transferCompanyProfits,
          onTap: (){
            Navigator.of(context).push(
              NavigateToPageWidget(
                  TransferOfCompanyProfits()),
            );
          },
        )
      ],
    );
  }
}
