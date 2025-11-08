import 'package:flutter/cupertino.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/custom_widget/details_view_of_data_business_widget.dart';

class DetailsViewOfDataBusiness extends StatelessWidget {
  const DetailsViewOfDataBusiness({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      itemCount: 10,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        return const DetailsViewOfDataBusinessWidget();
      },
    );
  }
}
