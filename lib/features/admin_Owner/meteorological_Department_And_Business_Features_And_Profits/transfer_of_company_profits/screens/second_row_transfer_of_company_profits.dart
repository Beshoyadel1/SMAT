import 'package:flutter/cupertino.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/image_with_two_text.dart';
import '../../../../../core/theming/assets.dart';
import '../../../../../core/utilies/map_of_all_app.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../core/language/language_constant.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/Row_bag_money_with_text.dart';

class SecondRowTransferOfCompanyProfits extends StatelessWidget {
  const SecondRowTransferOfCompanyProfits({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isTabletCustom = size.width <= ValuesOfAllApp.customTabWidth;
    return isTabletCustom?
    Column(
      spacing: 20,
      children: [
        ImageWithTwoText(
          imageSrc: AppImageKeys.provider_name,
          title: AppLanguageKeys.providerName,
          subTitle: 'مطعم شيف',
          titleColor: AppColors.cyanColor,
          subTitleColor: AppColors.blackColor,
          isSemiBold: true,
          textSizeTitle: 13,
          textSizeSubTitle:15,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RowBagMoneyWithText(
              text:AppLanguageKeys.totalBalance,
              subText:'1000 ريال',
              color: AppColors.greyColor,
            ),
            RowBagMoneyWithText(
              text:AppLanguageKeys.packageType,
              subText:'1000 ريال',
              color: AppColors.purpleColor,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RowBagMoneyWithText(
              text:AppLanguageKeys.companyBalance,
              subText:'1000 ريال',
              color: AppColors.cyanColor,
            ),
            RowBagMoneyWithText(
              text:AppLanguageKeys.adminCommission,
              subText:'1000 ريال',
              color: AppColors.greyColor,
            ),
          ],
        ),
      ],
    )
        :
    Column(
      spacing: 20,
      children: [
        ImageWithTwoText(
          imageSrc: AppImageKeys.provider_name,
          title: AppLanguageKeys.providerName,
          subTitle: 'مطعم شيف',
          titleColor: AppColors.cyanColor,
          subTitleColor: AppColors.blackColor,
          isSemiBold: true,
          textSizeTitle: 13,
          textSizeSubTitle:15,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RowBagMoneyWithText(
              text:AppLanguageKeys.totalBalance,
              subText:'1000 ريال',
              color: AppColors.greyColor,
            ),
            RowBagMoneyWithText(
              text:AppLanguageKeys.packageType,
              subText:'1000 ريال',
              color: AppColors.purpleColor,
            ),
            RowBagMoneyWithText(
              text:AppLanguageKeys.companyBalance,
              subText:'1000 ريال',
              color: AppColors.cyanColor,
            ),
            RowBagMoneyWithText(
              text:AppLanguageKeys.adminCommission,
              subText:'1000 ريال',
              color: AppColors.greyColor,
            ),
          ],
        ),
      ],
    );
  }
}
