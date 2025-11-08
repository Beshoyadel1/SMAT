import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_earnings_balance/first_screen_logout_dashboard/screens/second_part_in_transfer_of_earnings_balance.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_earnings_balance/first_screen_logout_dashboard/screens/first_part_in_transfer_of_earnings_balance.dart';
import '../../../../../features/admin_Owner/meteorological_Department_And_Business_Features_And_Profits/transfer_of_earnings_balance/first_screen_logout_dashboard/screens/last_two_button_in_transfer_of_earnings_balance.dart';
import '../../../../../core/theming/colors.dart';

class TransferOfEarningsBalance extends StatelessWidget {
  const TransferOfEarningsBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(vertical: 10,horizontal: 5),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          width: 400,
          height: 400,
          decoration: BoxDecoration(
            color: AppColors.scaffoldColor,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 30,
            children: [
              FirstPartInTransferOfEarningsBalance(),
              SecondPartInTransferOfEarningsBalance(),
              LastTwoButtonInTransferOfEarningsBalance(),
            ],
          ),
        ),
      ),
    );
  }
}