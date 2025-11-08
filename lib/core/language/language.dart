import 'package:flutter/material.dart';

import 'language_constant.dart';

List<Locale> supportedLocales = [
  const Locale('ar', 'SA'),
  const Locale('en', 'US'),
];

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static final Map<String, Map<String, String>> _localizedValues = {
    'ar': {

          ////Admin Owner////
          AppLanguageKeys.companyProfits: 'أرباح المنشأت',
          AppLanguageKeys.totalCompanyBalances: 'اجمالي ارصدة المنشأت',
          AppLanguageKeys.managementCommission: 'عمولة الأدارة',
          AppLanguageKeys.transferCompanyProfits: 'تحويل ارباح المنشأة',
          AppLanguageKeys.providerName: 'أسم المزود',
          AppLanguageKeys.transferNumber: 'رقم التحويل',
          AppLanguageKeys.transferDate: 'تاريخ التحويل',
          AppLanguageKeys.companyEarnings: 'ربح المنشأة',
          AppLanguageKeys.netProfit: 'صافي الربح',
          AppLanguageKeys.establishmentProfit: 'ربح المنشأة',
          AppLanguageKeys.paidSuccessfully: 'مدفوعه بنجاح',
          AppLanguageKeys.searchByNameOrCompanyNumber: 'بحث باسم او رقم المنشأة',
          AppLanguageKeys.totalBalance: 'الرصيد الاجمالي',
          AppLanguageKeys.packageType: 'نوع الباقة',
          AppLanguageKeys.companyBalance: 'رصيد المنشأة "شيف"',
          AppLanguageKeys.adminCommission: 'عمولة الأدارة',
          AppLanguageKeys.transferProfitBalance: 'تحويل رصيد الأرباح',
          AppLanguageKeys.transferBalance: 'تحويل الرصيد',
          AppLanguageKeys.latestProfitTransfers: 'أخر معاملات لتحويل الارباح',
          AppLanguageKeys.ibanOrAccountNumber: 'رقم الايبان او رقم الحساب',
          AppLanguageKeys.amount: 'المبلغ',
          AppLanguageKeys.maxTransferLimit: '(حد اقصي للتحويل هو 900 ريال)',
          AppLanguageKeys.confirmTransfer: 'تأكيد التحويل',
          AppLanguageKeys.allNotifications: 'جميع الإشعارات',
          AppLanguageKeys.search: 'بحث',
          AppLanguageKeys.cancel: 'إلغاء',
          AppLanguageKeys.name: 'الاسم',
          AppLanguageKeys.underService: 'تحت الخدمة',
          AppLanguageKeys.delivered: 'تم التسليم',
          AppLanguageKeys.requestRejected: 'رفض الطلب',
          AppLanguageKeys.newRequest: 'طلب جديد',
          AppLanguageKeys.internalServices: ' خدمات داخلية',
          AppLanguageKeys.notifications: 'الاشعارات',
          AppLanguageKeys.total: 'الإجمالي',
          AppLanguageKeys.maintenanceAndRepair: 'الصيانة والاصلاح',
          ////END////
    },
    'en': {

          ////Admin Owner////
          AppLanguageKeys.companyProfits: 'Company Profits',
          AppLanguageKeys.totalCompanyBalances: 'Total Company Balances',
          AppLanguageKeys.managementCommission: 'Management Commission',
          AppLanguageKeys.transferCompanyProfits: 'Transfer Company Profits',
          AppLanguageKeys.providerName: 'Provider Name',
          AppLanguageKeys.transferNumber: 'Transfer Number',
          AppLanguageKeys.transferDate: 'Transfer Date',
          AppLanguageKeys.companyEarnings: 'Company Earnings',
          AppLanguageKeys.netProfit: 'Net Profit',
          AppLanguageKeys.establishmentProfit: 'Establishment Profit',
          AppLanguageKeys.paidSuccessfully: 'Paid Successfully',
          AppLanguageKeys.searchByNameOrCompanyNumber: 'Search by name or company number',
          AppLanguageKeys.totalBalance: 'Total Balance',
          AppLanguageKeys.packageType: 'Package Type',
          AppLanguageKeys.companyBalance: 'Company Balance “Chief”',
          AppLanguageKeys.adminCommission: 'Admin Commission',
          AppLanguageKeys.transferProfitBalance: 'Transfer Profit Balance',
          AppLanguageKeys.transferBalance: 'Transfer Balance',
          AppLanguageKeys.latestProfitTransfers: 'Latest Profit Transfer Transactions',
          AppLanguageKeys.ibanOrAccountNumber: 'IBAN or Account Number',
          AppLanguageKeys.amount: 'Amount',
          AppLanguageKeys.maxTransferLimit: '(Maximum transfer limit is 900 SAR)',
          AppLanguageKeys.confirmTransfer: 'Confirm Transfer',
          AppLanguageKeys.allNotifications: 'All Notifications',
          AppLanguageKeys.search: 'Search',
          AppLanguageKeys.cancel: 'Cancel',
          AppLanguageKeys.name: 'Name',
          AppLanguageKeys.underService: 'Under Service',
          AppLanguageKeys.delivered: 'Delivered',
          AppLanguageKeys.requestRejected: 'Request Rejected',
          AppLanguageKeys.newRequest: 'New Request',
          AppLanguageKeys.internalServices: 'Internal Maintenance & Services',
          AppLanguageKeys.notifications: 'Notifications',
          AppLanguageKeys.total: 'Total',
          AppLanguageKeys.maintenanceAndRepair: 'Maintenance and repair',
          ////END////

    }
  };



  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  String translate(String key) {
    return _localizedValues[locale.languageCode]![key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return supportedLocales.contains(locale);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}