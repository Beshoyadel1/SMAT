import 'package:flutter/cupertino.dart';
import '../../../../../core/theming/assets.dart';
import '../../../../../core/theming/colors.dart';

class ContainerBagMoneyWidget extends StatelessWidget {
  final Color? color;
  const ContainerBagMoneyWidget({
    super.key,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.symmetric(vertical: 15,horizontal: 15),
      decoration: BoxDecoration(
        color:color?? AppColors.cyanColor,
        borderRadius: BorderRadius.all(Radius.circular(13)),
      ),
      child: Image.asset(AppImageKeys.bag_money),
    );
  }
}
