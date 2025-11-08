import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../core/theming/fonts.dart';
import '../../../../../core/theming/text_styles.dart';

class ContainerTextColorWidget extends StatelessWidget {
  final String text;
  final Color? textColor,colorBackGround;
  final double? horizontal,vertical, textSize;
  final void Function()? onTap;
  const ContainerTextColorWidget({
    super.key,
    required this.text,
    this.textColor,
    this.colorBackGround,
    this.horizontal,
    this.vertical,
    this.textSize,
    this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,
      child: Container(
        padding: EdgeInsetsGeometry.symmetric(horizontal:horizontal?? 30,vertical:vertical?? 10),
        decoration: BoxDecoration(
          color:colorBackGround?? AppColors.blackColor,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: TextInAppWidget(
          text:text,
          isTextCenter: true,
          textSize:textSize?? 13,
          fontWeightIndex: FontSelectionData.mediumFontFamily,
          textColor:textColor??AppColors.blackColor,
        ),
      ),
    );
  }
}
