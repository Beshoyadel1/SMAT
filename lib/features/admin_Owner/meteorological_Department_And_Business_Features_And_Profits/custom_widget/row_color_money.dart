import 'package:flutter/cupertino.dart';
import '../../../../../core/theming/assets.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../core/theming/fonts.dart';
import '../../../../../core/theming/text_styles.dart';

class RowColorMoney extends StatelessWidget {
  final String money;
  final Color? color;
  final double? textSize;
  const RowColorMoney({
    super.key,
    required this.money,
    this.color,
    this.textSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      children: [
        Image.asset(AppImageKeys.money,color: color??AppColors.blackColor,),
        TextInAppWidget(
          text:money,
          textSize: textSize ?? 13,
          fontWeightIndex: FontSelectionData.semiBoldFontFamily,
          textColor:color ?? AppColors.blackColor,
        ),
      ],
    );
  }
}
