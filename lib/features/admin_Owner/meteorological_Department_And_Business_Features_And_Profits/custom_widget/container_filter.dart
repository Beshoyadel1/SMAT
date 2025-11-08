import 'package:flutter/cupertino.dart';
import '../../../../../core/theming/assets.dart';
import '../../../../../core/theming/colors.dart';

class ContainerFilter extends StatelessWidget {
  final Color? color;
  final String? imagePath;

  const ContainerFilter({
    super.key,
    this.color,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.symmetric(vertical: 8,horizontal: 8),
      decoration: BoxDecoration(
        color:color?? AppColors.whiteColor,
        borderRadius: BorderRadius.all(Radius.circular(10)),
        border: Border.all(
            color: AppColors.greyColor.withOpacity(0.3)
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkColor.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        spacing: 10,
        children: [
          Image.asset(imagePath??AppImageKeys.filter5),
        ],
      ),
    );
  }
}
