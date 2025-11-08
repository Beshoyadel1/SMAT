import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/image_with_two_text.dart';
import '../../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/text_with_text_form_field_as_column2_widget.dart';
import '../../../../../../core/theming/assets.dart';
import '../../../../../../core/theming/colors.dart';
import '../../../../../../core/language/language_constant.dart';


class SecondPartInTransferOfEarningsBalance extends StatefulWidget {
  const SecondPartInTransferOfEarningsBalance({super.key});

  @override
  State<SecondPartInTransferOfEarningsBalance> createState() => _SecondPartInTransferOfEarningsBalanceState();
}

class _SecondPartInTransferOfEarningsBalanceState extends State<SecondPartInTransferOfEarningsBalance> {
  late TextEditingController textFormControllerName;

  @override
  void initState() {
    super.initState();
    textFormControllerName = TextEditingController();
  }

  @override
  void dispose() {
    textFormControllerName.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        ImageWithTwoText(
          imageSrc: AppImageKeys.provider_name,
          title: AppLanguageKeys.providerName,
          subTitle: 'مطعم شيف',
          titleColor: AppColors.cyanColor,
          subTitleColor: AppColors.blackColor,
          isSemiBold: true,
          textSizeTitle: 13,
          textSizeSubTitle:15,
        ),
       Row(
         spacing: 10,
         children: [
           Flexible(child: TextWithTextFormFieldAsColumn2Widget(text: AppLanguageKeys.name, hint: 'اسم المؤسسة')),
           Flexible(child: TextWithTextFormFieldAsColumn2Widget(
               text: AppLanguageKeys.ibanOrAccountNumber,
               hint:'SAR 545545445',
           )),
         ],
       ),
        TextWithTextFormFieldAsColumn2Widget(text: AppLanguageKeys.amount, hint: '',
          isRowText: true,
          text2: AppLanguageKeys.maxTransferLimit,
        ),
      ],
    );
  }
}
