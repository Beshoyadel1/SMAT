import 'package:flutter/cupertino.dart';
import 'details_view_of_data_business.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/business_Profits/screens/second_row_filter_time.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/business_Profits/screens/first_Row_Bag_Money_Container.dart';

class DataContainerInListDataBusinessProfits extends StatelessWidget {
  const DataContainerInListDataBusinessProfits({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        spacing: 30,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FirstRowBagMoneyContainer(),
          SizedBox(
            height: 30,
          ),
          SecondRowFilterTime(),
          DetailsViewOfDataBusiness()
        ],
      ),
    );
  }
}
