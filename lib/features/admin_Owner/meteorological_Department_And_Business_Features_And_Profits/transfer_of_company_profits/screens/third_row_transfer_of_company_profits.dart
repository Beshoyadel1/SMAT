import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_earnings_balance/first_screen_logout_dashboard/transfer_of_earnings_balance.dart';
import '../../../../../core/theming/fonts.dart';
import '../../../../../core/theming/text_styles.dart';
import '../../../../../core/language/language_constant.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/container_text_color_widget.dart';
import '../../../../../core/theming/colors.dart';

class ThirdRowTransferOfCompanyProfits extends StatelessWidget {
  const ThirdRowTransferOfCompanyProfits ({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20,
      children: [
        TextInAppWidget(
          text:AppLanguageKeys.transferProfitBalance,
          textSize: 15,
          fontWeightIndex: FontSelectionData.semiBoldFontFamily,
          textColor:AppColors.greyColor,
        ),
        ContainerTextColorWidget(
            text: AppLanguageKeys.transferBalance,
            colorBackGround: AppColors.purpleColor,
            textColor: AppColors.whiteColor,
            horizontal: 30,
            vertical: 10,
            textSize: 12,
            onTap: (){
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return const TransferOfEarningsBalance();
                },
              );
            },
        )
      ],
    );
  }
}
