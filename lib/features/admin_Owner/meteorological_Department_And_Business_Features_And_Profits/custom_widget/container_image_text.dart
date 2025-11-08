import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theming/assets.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../core/theming/fonts.dart';
import '../../../../../core/theming/text_styles.dart';


class ContainerImageText extends StatelessWidget {
  final Color? color,textColor;
  final String text;
  final String? imagePath;
  final bool?isIcon;
  final void Function()? onTap;
  const ContainerImageText({
    super.key,
    this.color,
    this.textColor,
    this.imagePath,
    required this.text,
    this.isIcon=false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsetsGeometry.symmetric(vertical: 8,horizontal: 15),
        decoration: BoxDecoration(
          color:color?? AppColors.cyanColor,
          borderRadius: BorderRadius.all(Radius.circular(30)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            isIcon!?
                Icon(Icons.check,color: AppColors.blackColor,)
                :
            Image.asset(imagePath??AppImageKeys.convert),
            TextInAppWidget(
              text:text,
              textSize: 13,
              fontWeightIndex: FontSelectionData.semiBoldFontFamily,
              textColor:textColor??AppColors.whiteColor,
            ),
          ],
        ),
      ),
    );
  }
}
