import 'package:flutter/cupertino.dart';
import '../../../../../core/language/language_constant.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/container_text_color_widget.dart';
import '../../../../../core/pages_widgets/text_form_field_widget.dart';
import '../../../../../core/theming/colors.dart';

class FirstRowTransferOfCompanyProfits extends StatefulWidget {
  const FirstRowTransferOfCompanyProfits ({super.key});

  @override
  State<FirstRowTransferOfCompanyProfits> createState() => _FirstRowTransferOfCompanyProfitsState();
}

class _FirstRowTransferOfCompanyProfitsState extends State<FirstRowTransferOfCompanyProfits> {
  late TextEditingController textFormController;

  @override
  void initState() {
    super.initState();
    textFormController = TextEditingController();
  }

  @override
  void dispose() {
    textFormController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Flexible(
          child: TextFormFieldWidget(
            textFormController: textFormController,
            hintText: AppLanguageKeys.searchByNameOrCompanyNumber,
            fillColor: AppColors.transparent,
            borderColor: AppColors.greyColor,
            hintTextSize: 12,
            hintTextColor: AppColors.darkColor.withOpacity(0.4),
            textSize: 15,
            textFormWidth: 500,
            textFormHeight: 35,
            contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
            enabledBorderRadius: BorderRadius.circular(10),
            focusedBorderRadius:BorderRadius.circular(10),
          ),
        ),
        Flexible(
          //flex: 2,
          child: ContainerTextColorWidget(
              text: AppLanguageKeys.search,
              colorBackGround: AppColors.cyanColor,
              textColor: AppColors.whiteColor,
              horizontal: 60,
              vertical: 10,
          ),
        )
      ],
    );
  }
}
