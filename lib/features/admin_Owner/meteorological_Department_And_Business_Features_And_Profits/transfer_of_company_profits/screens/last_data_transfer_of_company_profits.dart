import 'package:flutter/cupertino.dart';
import '../../../../../core/theming/fonts.dart';
import '../../../../../core/theming/text_styles.dart';
import '../../../../../core/language/language_constant.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/details_view_of_data_business_widget.dart';

class LastDataTransferOfCompanyProfits extends StatelessWidget {
  const LastDataTransferOfCompanyProfits ({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextInAppWidget(
          text:AppLanguageKeys.latestProfitTransfers,
          textSize: 15,
          fontWeightIndex: FontSelectionData.semiBoldFontFamily,
          textColor:AppColors.greyColor,
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(10),
          itemCount: 2,
          separatorBuilder: (context, index) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            return const DetailsViewOfDataBusinessWidget();
          },
        ),
      ],
    );
  }
}
