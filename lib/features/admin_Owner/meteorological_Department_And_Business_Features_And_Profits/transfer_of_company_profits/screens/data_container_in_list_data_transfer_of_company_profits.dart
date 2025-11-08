import 'package:flutter/cupertino.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_company_profits/screens/last_data_transfer_of_company_profits.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_company_profits/screens/third_row_transfer_of_company_profits.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_company_profits/screens/second_row_transfer_of_company_profits.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_company_profits/screens/first_row_transfer_of_company_profits.dart';

class DataContainerInListDataTransferOfCompanyProfits extends StatelessWidget {
  const DataContainerInListDataTransferOfCompanyProfits({super.key});

  @override
  Widget build(BuildContext context) {

    return Column(
      spacing: 50,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FirstRowTransferOfCompanyProfits(),
        SecondRowTransferOfCompanyProfits(),
        ThirdRowTransferOfCompanyProfits(),
        LastDataTransferOfCompanyProfits()
      ],
    );
  }
}
