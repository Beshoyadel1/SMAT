import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/notification_design_dashboard/logic/option_dashboard_cubit.dart';
import '../../../../../core/pages_widgets/text_form_field_widget.dart';
import '../../../../../core/theming/colors.dart';
import '../../../../../core/theming/fonts.dart';
import '../../../../../core/theming/text_styles.dart';

class TextWithTextFormFieldAsColumn2Widget extends StatelessWidget {
  final String text, hint;
  final String? text2;
  final List<String>? options;
  final TextEditingController textFormController = TextEditingController();
  final int? maxLines;
  final double?textFormWidth,textFormHeight,textSize1,textSize2;
  final bool? isRowText;
  final Color? textColor2;
  TextWithTextFormFieldAsColumn2Widget({
    super.key,
    required this.text,
    required this.hint,
    this.options,
    this.maxLines,
    this.textFormWidth,
    this.textFormHeight,
    this.isRowText=false,
    this.text2,
    this.textColor2,
    this.textSize1,
    this.textSize2
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isRowText!?
            Row(
              spacing: 5,
              children: [
                TextInAppWidget(
                  text: text,
                  textSize:textSize1?? 13,
                  fontWeightIndex: FontSelectionData.regularFontFamily,
                  textColor: AppColors.blackColor,
                ),
                TextInAppWidget(
                  text: text2??'',
                  textSize:textSize2?? 13,
                  fontWeightIndex: FontSelectionData.regularFontFamily,
                  textColor:textColor2?? AppColors.cyanColor,
                ),
              ],
            )
            :
        TextInAppWidget(
          text: text,
          textSize: 13,
          fontWeightIndex: FontSelectionData.regularFontFamily,
          textColor: AppColors.blackColor,
        ),
        const SizedBox(height: 8),

        options != null && options!.isNotEmpty
            ? BlocProvider(
          create: (_) => OptionDashboardCubit(),
          child: BlocBuilder<OptionDashboardCubit, String?>(
            buildWhen: (previous, current) => previous != current,
            builder: (context, selectedOption) {
              return SizedBox(
                height:textFormHeight?? 35,
                child: InputDecorator(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      dropdownColor: AppColors.whiteColor,
                      isExpanded: true,
                      value: selectedOption,
                      hint: TextInAppWidget(
                        text: hint,
                        textSize: 13,
                        fontWeightIndex: FontSelectionData.regularFontFamily,
                        textColor: AppColors.darkColor.withOpacity(0.4),
                      ),
                      items: options!
                          .map(
                            (option) => DropdownMenuItem(
                          value: option,
                          child: TextInAppWidget(
                            text: option,
                            textSize: 13,
                            fontWeightIndex: FontSelectionData.regularFontFamily,
                            textColor: AppColors.blackColor,
                          ),
                        ),
                      )
                          .toList(),
                      onChanged: (value) {
                        context.read<OptionDashboardCubit>().selectOption(value);
                        textFormController.text = value ?? "";
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        )
            : TextFormFieldWidget(
          textFormController: textFormController,
          fillColor: AppColors.transparent,
          borderColor: AppColors.darkColor.withOpacity(0.2),
          hintText: hint,
          hintTextSize: 11,
          hintTextColor: AppColors.darkColor.withOpacity(0.4),
          textSize: 11,
          contentPadding: EdgeInsetsGeometry.all(5),
          textFormHeight: maxLines != null && maxLines! > 1 ? null : (textFormHeight ?? 35),
          maxLines:maxLines,
          textFormWidth:textFormWidth,
        ),

      ],
    );
  }
}
