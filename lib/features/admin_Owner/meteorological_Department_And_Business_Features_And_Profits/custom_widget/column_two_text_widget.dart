import 'package:flutter/cupertino.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/row_color_money.dart';
import '../../../../../core/theming/assets.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../core/theming/fonts.dart';
import '../../../../../core/theming/text_styles.dart';

class ColumnTwoTextWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  final Color? titleColor,subTitleColor;
  final double? textSizeTitle,textSizeSubTitle;
  final bool isHaveDate,isMoney;
  const ColumnTwoTextWidget({
    super.key,
    required this.title,
    required this.subTitle,
    this.subTitleColor,
    this.titleColor,
    this.textSizeSubTitle,
    this.textSizeTitle,
    this.isHaveDate=false,
    this.isMoney=false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5,
      children: [
        TextInAppWidget(
          text:title,
          textSize:textSizeTitle?? 13,
          fontWeightIndex: FontSelectionData.semiBoldFontFamily,
          textColor:titleColor??AppColors.blackColor,
        ),
        isHaveDate ?
            Row(
              spacing: 5,
              children: [
                Image.asset(AppImageKeys.date),
                TextInAppWidget(
                  text:subTitle,
                  textSize:textSizeSubTitle?? 13,
                  fontWeightIndex: FontSelectionData.semiBoldFontFamily,
                  textColor:subTitleColor??AppColors.blackColor,
                ),
              ],
            )
            :isMoney?
        RowColorMoney(
            money: subTitle,
            textSize:textSizeSubTitle,
            color: subTitleColor,
         )
            :
        TextInAppWidget(
          text:subTitle,
          textSize:textSizeSubTitle?? 13,
          fontWeightIndex: FontSelectionData.semiBoldFontFamily,
          textColor:subTitleColor??AppColors.blackColor,
        ),
      ],
    );
  }
}
