import 'package:flutter/cupertino.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/image_with_two_text.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/container_image_text.dart';
import '../../../../../core/language/language_constant.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/column_two_text_widget.dart';
import '../../../../../core/theming/assets.dart';
import '../../../../../core/theming/colors.dart';


class DetailsViewOfDataBusinessWidget extends StatelessWidget {
  final String? imageSrc1,title1,subTitle1,title2,subTitle2,title3,subTitle3,title4,subTitle4,title5,subTitle5,title6,subTitle6,text7;
  final Color? titleColor1,subTitleColor1,titleColor2,titleColor3,titleColor4,subTitleColor4,titleColor5,subTitleColor5,titleColor6,subTitleColor6,textColor7;
  final double?textSizeTitle1,textSizeSubTitle1;
  final bool? isSemiBold1,isHaveDate3,isMoney456,isIcon7;
  const DetailsViewOfDataBusinessWidget({
    super.key,
    this.imageSrc1,
    this.title1,
    this.isSemiBold1,
    this.subTitle1,
    this.subTitleColor1,
    this.textSizeSubTitle1,
    this.textSizeTitle1,
    this.titleColor1,
    this.subTitle2,
    this.title2,
    this.titleColor2,
    this.isHaveDate3,
    this.subTitle3,
    this.title3,
    this.titleColor3,
    this.subTitle4,
    this.subTitleColor4,
    this.title4,
    this.titleColor4,
    this.isMoney456,
    this.subTitle5,
    this.subTitleColor5,
    this.title5,
    this.titleColor5,
    this.subTitle6,
    this.subTitleColor6,
    this.title6,
    this.titleColor6,
    this.isIcon7,
    this.text7,
    this.textColor7,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isMobile = size.width <= 900;
    bool isTabletCustom = size.width >900 && size.width <= 1112;
    return isTabletCustom?
      Container(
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
        child: Column(
          spacing: 20,
          children: [
            Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ImageWithTwoText(
                imageSrc:imageSrc1?? AppImageKeys.provider_name,
                title:title1?? AppLanguageKeys.providerName,
                subTitle:subTitle1?? 'مطعم شيف',
                titleColor:titleColor1?? AppColors.cyanColor,
                subTitleColor: subTitleColor1??AppColors.blackColor,
                isSemiBold:isSemiBold1?? true,
                textSizeTitle:textSizeTitle1?? 13,
                textSizeSubTitle:textSizeSubTitle1??15,
              ),
              ColumnTwoTextWidget(
                title:title2??AppLanguageKeys.transferNumber,
                subTitle:subTitle2?? '5421222',
                titleColor:titleColor2?? AppColors.greyColor,
              ),
              ColumnTwoTextWidget(
                title:title3??AppLanguageKeys.transferDate,
                subTitle:subTitle3?? '1/1/2024',
                titleColor:titleColor3?? AppColors.greyColor,
                isHaveDate:isHaveDate3?? true,
              ),
            ],
                ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ColumnTwoTextWidget(
                  title:title4??AppLanguageKeys.total,
                  subTitle:subTitle4?? '2000 ريــال',
                  titleColor:titleColor4?? AppColors.greyColor,
                  isMoney:isMoney456?? true,
                  subTitleColor:subTitleColor4?? AppColors.blackColor,
                ),
                ColumnTwoTextWidget(
                  title:title5??AppLanguageKeys.companyEarnings,
                  subTitle:subTitle5?? '2000 ريــال',
                  titleColor:titleColor5?? AppColors.greyColor,
                  isMoney:isMoney456?? true,
                  subTitleColor:subTitleColor5?? AppColors.redColor,
                ),
                ColumnTwoTextWidget(
                  title:title6 ?? AppLanguageKeys.netProfit,
                  subTitle:subTitle6?? '2000 ريــال',
                  titleColor:titleColor6?? AppColors.greyColor,
                  isMoney:isMoney456?? true,
                  subTitleColor:subTitleColor6?? AppColors.cyanColor,
                ),
              ],
            ),
            ContainerImageText(
              text:text7 ?? AppLanguageKeys.paidSuccessfully,
              isIcon: isIcon7 ?? true,
              textColor:textColor7 ?? AppColors.blackColor ,
            )
          ],
        ),
      )
       :isMobile?
      Container(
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
        child: Column(
          spacing: 20,
          children: [
            Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ImageWithTwoText(
                imageSrc:imageSrc1?? AppImageKeys.provider_name,
                title:title1?? AppLanguageKeys.providerName,
                subTitle:subTitle1?? 'مطعم شيف',
                titleColor:titleColor1?? AppColors.cyanColor,
                subTitleColor: subTitleColor1??AppColors.blackColor,
                isSemiBold:isSemiBold1?? true,
                textSizeTitle:textSizeTitle1?? 13,
                textSizeSubTitle:textSizeSubTitle1??15,
              ),
              ColumnTwoTextWidget(
                title:title2??AppLanguageKeys.transferNumber,
                subTitle:subTitle2?? '5421222',
                titleColor:titleColor2?? AppColors.greyColor,
              ),
            ],
                ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ColumnTwoTextWidget(
                  title:title3??AppLanguageKeys.transferDate,
                  subTitle:subTitle3?? '1/1/2024',
                  titleColor:titleColor3?? AppColors.greyColor,
                  isHaveDate:isHaveDate3?? true,
                ),
                ColumnTwoTextWidget(
                  title:title4??AppLanguageKeys.total,
                  subTitle:subTitle4?? '2000 ريــال',
                  titleColor:titleColor4?? AppColors.greyColor,
                  isMoney:isMoney456?? true,
                  subTitleColor:subTitleColor4?? AppColors.blackColor,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ColumnTwoTextWidget(
                  title:title5??AppLanguageKeys.companyEarnings,
                  subTitle:subTitle5?? '2000 ريــال',
                  titleColor:titleColor5?? AppColors.greyColor,
                  isMoney:isMoney456?? true,
                  subTitleColor:subTitleColor5?? AppColors.redColor,
                ),
                ColumnTwoTextWidget(
                  title:title6 ?? AppLanguageKeys.netProfit,
                  subTitle:subTitle6?? '2000 ريــال',
                  titleColor:titleColor6?? AppColors.greyColor,
                  isMoney:isMoney456?? true,
                  subTitleColor:subTitleColor6?? AppColors.cyanColor,
                ),
              ],
            ),
            ContainerImageText(
              text:text7 ?? AppLanguageKeys.paidSuccessfully,
              isIcon: isIcon7 ?? true,
              textColor:textColor7 ?? AppColors.blackColor ,
            )
          ],
        ),
      ):
      Container(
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
        child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ImageWithTwoText(
            imageSrc:imageSrc1?? AppImageKeys.provider_name,
            title:title1?? AppLanguageKeys.providerName,
            subTitle:subTitle1?? 'مطعم شيف',
            titleColor:titleColor1?? AppColors.cyanColor,
            subTitleColor: subTitleColor1??AppColors.blackColor,
            isSemiBold:isSemiBold1?? true,
            textSizeTitle:textSizeTitle1?? 13,
            textSizeSubTitle:textSizeSubTitle1??15,
          ),
          ColumnTwoTextWidget(
            title:title2??AppLanguageKeys.transferNumber,
            subTitle:subTitle2?? '5421222',
            titleColor:titleColor2?? AppColors.greyColor,
          ),
          ColumnTwoTextWidget(
            title:title3??AppLanguageKeys.transferDate,
            subTitle:subTitle3?? '1/1/2024',
            titleColor:titleColor3?? AppColors.greyColor,
            isHaveDate:isHaveDate3?? true,
          ),
          ColumnTwoTextWidget(
            title:title4??AppLanguageKeys.total,
            subTitle:subTitle4?? '2000 ريــال',
            titleColor:titleColor4?? AppColors.greyColor,
            isMoney:isMoney456?? true,
            subTitleColor:subTitleColor4?? AppColors.blackColor,
          ),
          ColumnTwoTextWidget(
            title:title5??AppLanguageKeys.companyEarnings,
            subTitle:subTitle5?? '2000 ريــال',
            titleColor:titleColor5?? AppColors.greyColor,
            isMoney:isMoney456?? true,
            subTitleColor:subTitleColor5?? AppColors.redColor,
          ),
          ColumnTwoTextWidget(
            title:title6 ?? AppLanguageKeys.netProfit,
            subTitle:subTitle6?? '2000 ريــال',
            titleColor:titleColor6?? AppColors.greyColor,
            isMoney:isMoney456?? true,
            subTitleColor:subTitleColor6?? AppColors.cyanColor,
          ),
          ContainerImageText(
            text:text7 ?? AppLanguageKeys.paidSuccessfully,
            isIcon: isIcon7 ?? true,
            textColor:textColor7 ?? AppColors.blackColor ,
          )
        ],
            ),
      );
  }
}
