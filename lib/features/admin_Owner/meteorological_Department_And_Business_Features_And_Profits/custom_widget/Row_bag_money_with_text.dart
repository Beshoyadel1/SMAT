import 'package:flutter/cupertino.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../core/theming/fonts.dart';
import '../../../../../core/theming/text_styles.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/container_bag_money_widget.dart';

class RowBagMoneyWithText extends StatelessWidget {
  final String text,subText;
  final Color? color;
  const RowBagMoneyWithText({
    super.key,
    required this.text,
    required this.subText,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Row(
        spacing: 10,
        children: [
          ContainerBagMoneyWidget(
            color: color,
          ),
          Expanded(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextInAppWidget(
                  text:text,
                  textSize: 13,
                  fontWeightIndex: FontSelectionData.semiBoldFontFamily,
                  textColor:AppColors.blackColor,
                ),
                TextInAppWidget(
                  text:subText,
                  textSize: 13,
                  fontWeightIndex: FontSelectionData.mediumFontFamily,
                  textColor:color??AppColors.blackColor,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
