import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/business_Profits/screens/data_container_in_list_data_business_Profits.dart';
import '../../../../../core/theming/colors.dart';

class ListDataBusinessProfits extends StatelessWidget {
  const ListDataBusinessProfits({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.all(10),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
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
      child: DataContainerInListDataBusinessProfits(),
    );
  }
}
