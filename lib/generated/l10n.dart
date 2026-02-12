// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Rayz Ecommerce`
  String get title {
    return Intl.message('Rayz Ecommerce', name: 'title', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Confirm Password`
  String get confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `First Name`
  String get first_name {
    return Intl.message('First Name', name: 'first_name', desc: '', args: []);
  }

  /// `Last Name`
  String get last_name {
    return Intl.message('Last Name', name: 'last_name', desc: '', args: []);
  }

  /// `Phone Number`
  String get phone_number {
    return Intl.message(
      'Phone Number',
      name: 'phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Write your family name here...`
  String get hinttextfamily {
    return Intl.message(
      'Write your family name here...',
      name: 'hinttextfamily',
      desc: '',
      args: [],
    );
  }

  /// `Write your name here...`
  String get hinttextname {
    return Intl.message(
      'Write your name here...',
      name: 'hinttextname',
      desc: '',
      args: [],
    );
  }

  /// `+966123456789`
  String get hinttextphone {
    return Intl.message(
      '+966123456789',
      name: 'hinttextphone',
      desc: '',
      args: [],
    );
  }

  /// `rayz@rayz123456.com`
  String get hinttextemail {
    return Intl.message(
      'rayz@rayz123456.com',
      name: 'hinttextemail',
      desc: '',
      args: [],
    );
  }

  /// `Password...`
  String get hinttextpassword {
    return Intl.message(
      'Password...',
      name: 'hinttextpassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password...`
  String get hinttextconfirmpassword {
    return Intl.message(
      'Confirm Password...',
      name: 'hinttextconfirmpassword',
      desc: '',
      args: [],
    );
  }

  /// `Register New Account`
  String get register {
    return Intl.message(
      'Register New Account',
      name: 'register',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Or`
  String get or {
    return Intl.message('Or', name: 'or', desc: '', args: []);
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Home`
  String get homeScreen {
    return Intl.message('Home', name: 'homeScreen', desc: '', args: []);
  }

  /// `Points`
  String get myPoints {
    return Intl.message('Points', name: 'myPoints', desc: '', args: []);
  }

  /// `forget password?`
  String get forget_password {
    return Intl.message(
      'forget password?',
      name: 'forget_password',
      desc: '',
      args: [],
    );
  }

  /// `Enter email related to account `
  String get Enter_email_related_to_account {
    return Intl.message(
      'Enter email related to account ',
      name: 'Enter_email_related_to_account',
      desc: '',
      args: [],
    );
  }

  /// `Not reached message?`
  String get Nomessage {
    return Intl.message(
      'Not reached message?',
      name: 'Nomessage',
      desc: '',
      args: [],
    );
  }

  /// `send`
  String get send {
    return Intl.message('send', name: 'send', desc: '', args: []);
  }

  /// `Welcome,`
  String get profile_welcome {
    return Intl.message(
      'Welcome,',
      name: 'profile_welcome',
      desc: '',
      args: [],
    );
  }

  /// `My Account`
  String get profile_account_section {
    return Intl.message(
      'My Account',
      name: 'profile_account_section',
      desc: '',
      args: [],
    );
  }

  /// `Account Information`
  String get profile_account_info {
    return Intl.message(
      'Account Information',
      name: 'profile_account_info',
      desc: '',
      args: [],
    );
  }

  /// `My Orders`
  String get profile_my_orders {
    return Intl.message(
      'My Orders',
      name: 'profile_my_orders',
      desc: '',
      args: [],
    );
  }

  /// `Favorites`
  String get profile_favorites {
    return Intl.message(
      'Favorites',
      name: 'profile_favorites',
      desc: '',
      args: [],
    );
  }

  /// `My Preferences`
  String get profile_preferences_section {
    return Intl.message(
      'My Preferences',
      name: 'profile_preferences_section',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get profile_language {
    return Intl.message(
      'Language',
      name: 'profile_language',
      desc: '',
      args: [],
    );
  }

  /// `Arabic`
  String get profile_language_arabic {
    return Intl.message(
      'Arabic',
      name: 'profile_language_arabic',
      desc: '',
      args: [],
    );
  }

  /// `Theme`
  String get profile_theme {
    return Intl.message('Theme', name: 'profile_theme', desc: '', args: []);
  }

  /// `Light Theme (Default)`
  String get profile_theme_light {
    return Intl.message(
      'Light Theme (Default)',
      name: 'profile_theme_light',
      desc: '',
      args: [],
    );
  }

  /// `Help & Support`
  String get profile_help_support_section {
    return Intl.message(
      'Help & Support',
      name: 'profile_help_support_section',
      desc: '',
      args: [],
    );
  }

  /// `Contact Us`
  String get profile_contact_us {
    return Intl.message(
      'Contact Us',
      name: 'profile_contact_us',
      desc: '',
      args: [],
    );
  }

  /// `Privacy & Usage Policy`
  String get profile_privacy_policy {
    return Intl.message(
      'Privacy & Usage Policy',
      name: 'profile_privacy_policy',
      desc: '',
      args: [],
    );
  }

  /// `Return & Exchange Policy`
  String get profile_return_policy {
    return Intl.message(
      'Return & Exchange Policy',
      name: 'profile_return_policy',
      desc: '',
      args: [],
    );
  }

  /// `Rate Our App`
  String get profile_rate_app {
    return Intl.message(
      'Rate Our App',
      name: 'profile_rate_app',
      desc: '',
      args: [],
    );
  }

  /// `Invite Your Friends`
  String get profile_invite_friends {
    return Intl.message(
      'Invite Your Friends',
      name: 'profile_invite_friends',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get profile_logout {
    return Intl.message('Logout', name: 'profile_logout', desc: '', args: []);
  }

  /// `Stay in touch with us`
  String get profile_stay_in_touch {
    return Intl.message(
      'Stay in touch with us',
      name: 'profile_stay_in_touch',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Date of Birth`
  String get date_of_birth {
    return Intl.message(
      'Date of Birth',
      name: 'date_of_birth',
      desc: '',
      args: [],
    );
  }

  /// `DD/MM/YYYY`
  String get hint_date_format {
    return Intl.message(
      'DD/MM/YYYY',
      name: 'hint_date_format',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get gender {
    return Intl.message('Gender', name: 'gender', desc: '', args: []);
  }

  /// `Select Gender`
  String get select_gender {
    return Intl.message(
      'Select Gender',
      name: 'select_gender',
      desc: '',
      args: [],
    );
  }

  /// `Male`
  String get male {
    return Intl.message('Male', name: 'male', desc: '', args: []);
  }

  /// `Female`
  String get female {
    return Intl.message('Female', name: 'female', desc: '', args: []);
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Delete Account`
  String get delete_account {
    return Intl.message(
      'Delete Account',
      name: 'delete_account',
      desc: '',
      args: [],
    );
  }

  /// `You are about to delete your account!`
  String get delete_account_title {
    return Intl.message(
      'You are about to delete your account!',
      name: 'delete_account_title',
      desc: '',
      args: [],
    );
  }

  /// `Deleting the account will lead to cancelling all orders and deleting all data associated with this account permanently.`
  String get delete_account_desc {
    return Intl.message(
      'Deleting the account will lead to cancelling all orders and deleting all data associated with this account permanently.',
      name: 'delete_account_desc',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Data updated successfully!`
  String get update_success_title {
    return Intl.message(
      'Data updated successfully!',
      name: 'update_success_title',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Order History`
  String get order_history {
    return Intl.message(
      'Order History',
      name: 'order_history',
      desc: '',
      args: [],
    );
  }

  /// `Order Number`
  String get order_number {
    return Intl.message(
      'Order Number',
      name: 'order_number',
      desc: '',
      args: [],
    );
  }

  /// `Order Date`
  String get order_date {
    return Intl.message('Order Date', name: 'order_date', desc: '', args: []);
  }

  /// `Total Amount`
  String get total_amount {
    return Intl.message(
      'Total Amount',
      name: 'total_amount',
      desc: '',
      args: [],
    );
  }

  /// `View Order Details`
  String get view_order_details {
    return Intl.message(
      'View Order Details',
      name: 'view_order_details',
      desc: '',
      args: [],
    );
  }

  /// `Order Details`
  String get order_details {
    return Intl.message(
      'Order Details',
      name: 'order_details',
      desc: '',
      args: [],
    );
  }

  /// `Order Again`
  String get order_again {
    return Intl.message('Order Again', name: 'order_again', desc: '', args: []);
  }

  /// `Order Summary`
  String get order_summary {
    return Intl.message(
      'Order Summary',
      name: 'order_summary',
      desc: '',
      args: [],
    );
  }

  /// `Total:`
  String get total {
    return Intl.message('Total:', name: 'total', desc: '', args: []);
  }

  /// `({count} items)`
  String items_count(Object count) {
    return Intl.message(
      '($count items)',
      name: 'items_count',
      desc: '',
      args: [count],
    );
  }

  /// `Shipping Fees:`
  String get shipping_fees {
    return Intl.message(
      'Shipping Fees:',
      name: 'shipping_fees',
      desc: '',
      args: [],
    );
  }

  /// `Order Total`
  String get order_total {
    return Intl.message('Order Total', name: 'order_total', desc: '', args: []);
  }

  /// `VAT`
  String get vat {
    return Intl.message('VAT', name: 'vat', desc: '', args: []);
  }

  /// `You earned {points} points on this order`
  String points_earned(Object points) {
    return Intl.message(
      'You earned $points points on this order',
      name: 'points_earned',
      desc: '',
      args: [points],
    );
  }

  /// `Shipment`
  String get shipment {
    return Intl.message('Shipment', name: 'shipment', desc: '', args: []);
  }

  /// `Shipment {number}`
  String shipment_with_number(Object number) {
    return Intl.message(
      'Shipment $number',
      name: 'shipment_with_number',
      desc: '',
      args: [number],
    );
  }

  /// `Order Status`
  String get order_status {
    return Intl.message(
      'Order Status',
      name: 'order_status',
      desc: '',
      args: [],
    );
  }

  /// `Processed`
  String get order_status_processed {
    return Intl.message(
      'Processed',
      name: 'order_status_processed',
      desc: '',
      args: [],
    );
  }

  /// `Shipping Address`
  String get shipping_address {
    return Intl.message(
      'Shipping Address',
      name: 'shipping_address',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get payment_method {
    return Intl.message(
      'Payment Method',
      name: 'payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Cash on Delivery`
  String get cash_on_delivery {
    return Intl.message(
      'Cash on Delivery',
      name: 'cash_on_delivery',
      desc: '',
      args: [],
    );
  }

  /// `product from trusted source `
  String get product {
    return Intl.message(
      'product from trusted source ',
      name: 'product',
      desc: '',
      args: [],
    );
  }

  /// ` heat protector`
  String get heatkeeper {
    return Intl.message(
      ' heat protector',
      name: 'heatkeeper',
      desc: '',
      args: [],
    );
  }

  /// `add to cart `
  String get add_to {
    return Intl.message('add to cart ', name: 'add_to', desc: '', args: []);
  }

  /// `Resend`
  String get resend {
    return Intl.message('Resend', name: 'resend', desc: '', args: []);
  }

  /// `Change Password`
  String get change_password {
    return Intl.message(
      'Change Password',
      name: 'change_password',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully!`
  String get password_changed_success {
    return Intl.message(
      'Password changed successfully!',
      name: 'password_changed_success',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
