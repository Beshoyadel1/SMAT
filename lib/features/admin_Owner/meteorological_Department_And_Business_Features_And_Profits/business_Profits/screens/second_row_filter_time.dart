import 'package:flutter/cupertino.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/select_time_profit_service_widget.dart';
import '../../../../../core/language/language_constant.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/container_text_color_widget.dart';
import '../../../../../core/pages_widgets/text_form_field_widget.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/container_filter.dart';

class SecondRowFilterTime extends StatefulWidget {
  const SecondRowFilterTime ({super.key});

  @override
  State<SecondRowFilterTime> createState() => _SecondRowFilterTimeState();
}

class _SecondRowFilterTimeState extends State<SecondRowFilterTime> {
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
    Size size = MediaQuery.of(context).size;
    bool isTabletCustom = size.width <= 1030;
    return isTabletCustom?
    Column(
      spacing: 20,
      children: [
        Row(
          spacing: 10,
          children: [
            ContainerFilter(),
            SelectTimeProfitServiceWidget(
              hint: '00/00/0000',
              backGroundColor: AppColors.whiteColor,
              textColor: AppColors.greyColor,
              isTime: true,
              borderColor:AppColors.greyColor,
              width: 150,
              borderRadius: 10,
            ),
            SelectTimeProfitServiceWidget(
              hint: '00/00/0000',
              backGroundColor: AppColors.whiteColor,
              textColor: AppColors.greyColor,
              isTime: true,
              borderColor:AppColors.greyColor,
              width: 150,
              borderRadius: 10,
            ),
            Flexible(
              child: TextFormFieldWidget(
                textFormController: textFormController,
                hintText: AppLanguageKeys.search,
                fillColor: AppColors.transparent,
                borderColor: AppColors.greyColor,
                hintTextSize: 12,
                hintTextColor: AppColors.darkColor.withOpacity(0.4),
                textSize: 15,
                textFormWidth: 200,
                textFormHeight: 35,
                contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                enabledBorderRadius: BorderRadius.circular(10),
                focusedBorderRadius:BorderRadius.circular(10),
              ),
            ),

          ],
        ),
        SizedBox(
          width: double.infinity,
          child: ContainerTextColorWidget(
            text: AppLanguageKeys.search,
            colorBackGround: AppColors.greyColor,
            textColor: AppColors.whiteColor,
          ),
        )
      ],
    )
        :
      Row(
      spacing: 10,
      children: [
        ContainerFilter(),
        SelectTimeProfitServiceWidget(
          hint: '00/00/0000',
          backGroundColor: AppColors.whiteColor,
          textColor: AppColors.greyColor,
          isTime: true,
          borderColor:AppColors.greyColor,
          width: 150,
          borderRadius: 10,
        ),
        SelectTimeProfitServiceWidget(
          hint: '00/00/0000',
          backGroundColor: AppColors.whiteColor,
          textColor: AppColors.greyColor,
          isTime: true,
          borderColor:AppColors.greyColor,
          width: 150,
          borderRadius: 10,
        ),
        Flexible(
          child: TextFormFieldWidget(
            textFormController: textFormController,
            hintText: AppLanguageKeys.search,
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
          child: ContainerTextColorWidget(
              text: AppLanguageKeys.search,
              colorBackGround: AppColors.greyColor,
              textColor: AppColors.whiteColor,
          ),
        )
      ],
    );
  }
}
