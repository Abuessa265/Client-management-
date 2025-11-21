import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:thibaudbdx_flutter/change_language.dart';
import 'package:thibaudbdx_flutter/features/auth/presentation/Enter_email_screen.dart';
import 'package:thibaudbdx_flutter/features/auth/presentation/forget_pass_otp.dart';
import 'package:thibaudbdx_flutter/features/auth/presentation/reset_password_screen.dart';
import 'package:thibaudbdx_flutter/features/auth/presentation/sigin_up_verify_otp.dart';
import 'package:thibaudbdx_flutter/features/auth/presentation/signin.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/presentation/edit_meeting_client_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/presentation/client_notes_text_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/presentation/client_notes_voice_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/presentation/client_text_note_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/presentation/client_voice_note_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/presentation/edit_text_note_client_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/presentation/edit_voice_note_client_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/presentation/edit_task_client_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/presentation/client_tasting_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/presentation/edit_tasting_status_client_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/presentation/c_customers_details.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/presentation/client_meeting_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/presentation/client_task_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/sales/presentation/client_customer_invoice_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/sales/presentation/client_sales_create.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/update_customer/presentation/update_contact_client_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/presentation/edit_text_note_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/presentation/edit_voice_note_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/presentation/scanner_new_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/presentation/edit_meeting_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/presentation/edit_task_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/presentation/edit_tasting_status_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/presentation/prospect_customer_invoice_screen.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/presentation/add_a_meeting_screen.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/presentation/add_a_task_screen.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/presentation/add_a_tasting_screen.dart';
import 'package:thibaudbdx_flutter/features/home/presentation/add_meeting_task_tasting_screen.dart';
import 'package:thibaudbdx_flutter/features/home/presentation/home_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/add_product_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/address_details_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/all_map_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/data_import_export_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/faq_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/import_data_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/import_export_data_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/new_tag_prospect_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/product_details_more.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/product_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/prospect_persolnal_doc_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/setting_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/subscription_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/support_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/tags_prospect_screen.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/update_password_more.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/update_profile_more.dart';
import 'package:thibaudbdx_flutter/features/more/presentation/update_tag_prospect_screen.dart';
import 'package:thibaudbdx_flutter/features/notes_main/presentation/edit_text_note_main_screen.dart';
import 'package:thibaudbdx_flutter/features/notes_main/presentation/edit_voice_note_main_screen.dart';
import 'package:thibaudbdx_flutter/features/notes_main/presentation/notes_text_details_screen_main.dart';
import 'package:thibaudbdx_flutter/features/notes_main/presentation/notes_voice_details_screen_main.dart';
import 'package:thibaudbdx_flutter/features/notes_main/presentation/text_note_screen_main.dart';
import 'package:thibaudbdx_flutter/features/notes_main/presentation/voice_note_screen_main.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/presentation/notes_text_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/presentation/notes_voice_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/presentation/text_note_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/presentation/voice_note_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/presentation/import_from_csv_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/presentation/p_customers_details.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/presentation/prospect_contact_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/presentation/prospect_nare_me_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/presentation/sales_create.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/presentation/update_contact_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/presentation/create_meeting_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/presentation/meeting_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/presentation/create_task_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/presentation/task_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/presentation/tasting_details_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/presentation/tasting_status_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_voice_note/presentation/create_voice_note_screen.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_voice_note/voice_details_new.dart';
import 'package:thibaudbdx_flutter/features/testing_main/presentation/edit_tasting_main_status_screen.dart';
import 'package:thibaudbdx_flutter/features/testing_main/presentation/tasting_details_main_screen.dart';
import 'package:thibaudbdx_flutter/features/testing_main/presentation/tasting_status_main_screen.dart';

import 'package:thibaudbdx_flutter/navigation_screen.dart';
import '../features/auth/presentation/forgot_password_screen.dart';
import '../features/auth/presentation/sing_up_screen.dart';
import '../features/contact_main/prospect_contact/update_customer/presentation/add_contact_screen.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;
  static const String choosePlanScreen = '/choosePlanScreen';
  static const String loginScreen = '/loginScreen';
  static const String singUpScreen = '/singUpScreen';
  static const String homeScreen = '/homeScreen';
  static const String bottomNavBar = '/bottomNavBar';
  static const String siginUpVerifyOtp = '/siginUpVerifyOtp';
  static const String enterEmailScreen = '/enterEmailScreen';
  static const String resetPasswordScreen = '/resetPasswordScreen';
  static const String forgotPasswordScreen = '/forgotPasswordScreen';
  static const String addContactScreen = '/addContactScreen';
  static const String createMeetingScreen = '/createMeetingScreen';
  static const String createVoiceNotesScreen = '/createVoiceNotesScreen';
  static const String tastingStatusScreen = '/tastingStatusScreen';
  static const String signinScreen = '/signinScreen';
  static const String forgetPassOtp = '/forgetPassOtp';
  static const String pCustomersDetails = '/pCustomersDetails';
  static const String meetingDetailsScreen = '/meetingDetailsScreen';
  static const String clientMeetingDetailsScreen =
      '/clientMeetingDetailsScreen';
  static const String taskDetailsScreen = '/taskDetailsScreen';
  static const String clientTaskDetailsScreen = '/clientTaskDetailsScreen';
  static const String voiceDetailsNew = '/voiceDetailsNew';
  static const String tastingDetailsScreen = '/tastingDetailsScreen';
  static const String textNoteScreen = '/textNoteScreen';
  static const String voiceNoteScreen = '/voiceNoteScreen';
  static const String tastingStatusMainScreen = '/tastingStatusMainScreen';
  static const String subscriptionScreen = '/subscriptionScreen';
  static const String prospectPersolnalDocScreen =
      '/prospectPersolnalDocScreen';
  static const String tagsProspectScreen = '/tagsProspectScreen';
  static const String newTagProspectScreen = '/newTagProspectScreen';
  static const String updateTagProspectScreen = '/updateTagProspectScreen';
  static const String addressDetailsScreen = '/addressDetailsScreen';
  static const String scannerScreen = '/scannerScreen';
  static const String prospectNareMeScreen = '/prospectNareMeScreen';
  static const String createTaskScreen = '/createTaskScreen';
  static const String productScreen = '/productScreen';
  static const String addMeetingTaskTastingScreen =
      '/addMeetingTaskTastingScreen';

  static const String notesVoiceDetailsScreenMain =
      '/notesVoiceDetailsScreenMain';

  static const String addProductScreen = '/addProductScreen';
  static const String productDetailsMore = '/productDetailsMore';
  static const String faqScreen = '/faqScreen';
  static const String supportScreen = '/supportScreen';
  static const String settingScreen = '/settingScreen';
  static const String updateProfileMore = '/updateProfileMore';
  static const String updatePasswordMore = '/updatePasswordMore';
  static const String updateContactScreen = '/updateContactScreen';
  static const String createSalesScreen = '/createSalesScreen';
  static const String notesTextDetailsScreen = '/notesTextDetailsScreen';
  static const String clientNotesTextDetailsScreen =
      '/clientNotesTextDetailsScreen';
  static const String notesVoiceDetailsScreen = '/notesVoiceDetailsScreen';
  static const String clientNotesVoiceDetailsScreen =
      '/clientNotesVoiceDetailsScreen';
  static const String textNoteScreenMain = '/textNoteScreenMain';
  static const String voiceNoteScreenMain = '/voiceNoteScreenMain';
  static const String notesTextDetailsScreenMain =
      '/notesTextDetailsScreenMain';

  static const String tastingDetailsMainScreen = '/tastingDetailsMainScreen';
  static const String importFromCsvScreen = '/importFromCsvScreen';
  static const String prospectContactScreen = '/prospectContactScreen';
  static const String cCustomersDetails = '/cCustomersDetails';
  static const String clientTextNoteScreen = '/clientTextNoteScreen';
  static const String clientVoiceNoteScreen = '/clientVoiceNoteScreen';
  static const String clientTastingDetailsScreen =
      '/clientTastingDetailsScreen';

  static const String clientSalesCreate = '/clientSalesCreate';
  static const String addAMeetingScreen = '/addAMeetingScreen';
  static const String addATastingScreen = '/addATastingScreen';
  static const String addATaskScreen = '/addATaskScreen';
  static const String dataImportExportScreen = '/dataImportExportScreen';
  static const String importDataScreen = '/importDataScreen';
  static const String prospectCustomerInvoiceScreen =
      '/prospectCustomerInvoiceScreen';
  static const String importExportDataScreen = '/importExportDataScreen';
  static const String clientCustomerInvoiceScreen =
      '/clientCustomerInvoiceScreen';

  static const String editMeetingScreen = '/editMeetingScreen';
  static const String editMeetingClientScreen = '/editMeetingClientScreen';
  static const String editTaskScreen = '/editTaskScreen';
  static const String editTaskClientScreen = '/editTaskClientScreen';
  static const String editTextNoteScreen = '/editTextNoteScreen';
  static const String editTextNoteClientScreen = '/editTextNoteClientScreen';
  static const String editVoiceNoteScreen = '/editVoiceNoteScreen';
  static const String editVoiceNoteClientScreen = '/editVoiceNoteClientScreen';
  static const String editTastingStatusScreen = '/editTastingStatusScreen';
  static const String editTastingStatusClientScreen =
      '/editTastingStatusClientScreen';
  static const String scannerNewScreen = '/scannerNewScreen';
  static const String allMapScreen = '/allMapScreen';
  static const String editTextNoteMainScreen = '/editTextNoteMainScreen';
  static const String editVoiceNoteMainScreen = '/editVoiceNoteMainScreen';
  static const String editTastingMainStatusScreen =
      '/editTastingMainStatusScreen';
  static const String updateContactClientScreen = '/updateContactClientScreen';
  static const String changeLanguageScreen = '/changeLanguageScreen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // case Routes.loadingScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(widget: const Loading(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => const Loading());

      // case Routes.choosePlanScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: ChoosePlanScreen(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => ChoosePlanScreen());

      case Routes.bottomNavBar:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: BottomNavBar(), settings: settings)
            : CupertinoPageRoute(builder: (context) => BottomNavBar());

      // case Routes.signupScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(widget: SignupScreen(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => SignupScreen());

      case Routes.homeScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: HomeScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => HomeScreen());

      case Routes.singUpScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SignUpScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SignUpScreen());

      case Routes.addContactScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddContactScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => AddContactScreen());

      case Routes.allMapScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: AllMapScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => AllMapScreen());

      case Routes.updateContactScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: UpdateContactScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => UpdateContactScreen());

      case Routes.tastingDetailsMainScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TastingDetailsMainScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => TastingDetailsMainScreen());

      case Routes.prospectContactScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ProspectContactScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ProspectContactScreen());

      case Routes.updateContactClientScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: UpdateContactClientScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => UpdateContactClientScreen());

      case Routes.createSalesScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: CreateSalesScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => CreateSalesScreen());

      case Routes.createMeetingScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: CreateMeetingScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => CreateMeetingScreen());

      case Routes.createVoiceNotesScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: CreateVoiceNotesScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => CreateVoiceNotesScreen());

      case Routes.changeLanguageScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ChangeLanguageScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ChangeLanguageScreen());

      case Routes.siginUpVerifyOtp:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: SiginUpVerifyOtp(
                  email: args['email'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => SiginUpVerifyOtp(
                      email: args['email'],
                    ));

      case Routes.enterEmailScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: RestPasswordScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => RestPasswordScreen());

      case Routes.resetPasswordScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ResetPasswordScreen(email: args['email']),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) =>
                    ResetPasswordScreen(email: args['email']));

      case Routes.forgotPasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ForgotPasswordScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ForgotPasswordScreen());

      case Routes.tastingStatusScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TastingStatusScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => TastingStatusScreen());

      case Routes.signinScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SigninScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SigninScreen());

      case Routes.forgetPassOtp:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ForgetPassOtp(email: args['email']), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ForgetPassOtp(email: args['email']));

      case Routes.pCustomersDetails:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: PCustomersDetails(), settings: settings)
            : CupertinoPageRoute(builder: (context) => PCustomersDetails());

      case Routes.cCustomersDetails:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: CCustomersDetails(), settings: settings)
            : CupertinoPageRoute(builder: (context) => CCustomersDetails());

      case Routes.textNoteScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TextNoteScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => TextNoteScreen());

      case Routes.voiceNoteScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: VoiceNoteScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => VoiceNoteScreen());

      case Routes.tastingStatusMainScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TastingStatusMainScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => TastingStatusMainScreen());

      case Routes.subscriptionScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: SubscriptionScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SubscriptionScreen());

      case Routes.prospectPersolnalDocScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ProspectPersolnalDocScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ProspectPersolnalDocScreen());

      case Routes.tagsProspectScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TagsProspectScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => TagsProspectScreen());

      case Routes.newTagProspectScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: NewTagProspectScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => NewTagProspectScreen());

      case Routes.updateTagProspectScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: UpdateTagProspectScreen(
                    id: args['id'], name: args['name'], color: args['color']),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => UpdateTagProspectScreen(
                    id: args['id'], name: args['name'], color: args['color']));

      case Routes.addressDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddressDetailsScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => AddressDetailsScreen());

      // case Routes.scannerScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(widget: ScannerScreen(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => ScannerScreen());

      case Routes.addMeetingTaskTastingScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddMeetingTaskTastingScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => AddMeetingTaskTastingScreen());

      case Routes.createTaskScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: CreateTaskScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => CreateTaskScreen());

      case Routes.prospectNareMeScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ProspectNareMeScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ProspectNareMeScreen());

      case Routes.productScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: ProductScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ProductScreen());

      case Routes.addProductScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddProductScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => AddProductScreen());

      case Routes.productDetailsMore:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ProductDetailsMore(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ProductDetailsMore());

      case Routes.faqScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: FaqScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => FaqScreen());

      case Routes.supportScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SupportScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SupportScreen());

      case Routes.settingScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SettingScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SettingScreen());

      case Routes.updateProfileMore:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: UpdateProfileMore(), settings: settings)
            : CupertinoPageRoute(builder: (context) => UpdateProfileMore());

      case Routes.updatePasswordMore:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: UpdatePasswordMore(), settings: settings)
            : CupertinoPageRoute(builder: (context) => UpdatePasswordMore());

      case Routes.textNoteScreenMain:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TextNoteScreenMain(), settings: settings)
            : CupertinoPageRoute(builder: (context) => TextNoteScreenMain());

      case Routes.voiceNoteScreenMain:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: VoiceNoteScreenMain(), settings: settings)
            : CupertinoPageRoute(builder: (context) => VoiceNoteScreenMain());

      case Routes.importFromCsvScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ImportFromCsvScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ImportFromCsvScreen());

      case Routes.addAMeetingScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddAMeetingScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => AddAMeetingScreen());

      case Routes.addATastingScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddATastingScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => AddATastingScreen());

      case Routes.addATaskScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddATaskScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => AddATaskScreen());

      case Routes.dataImportExportScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: DataImportExportScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => DataImportExportScreen());

      case Routes.importDataScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ImportDataScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ImportDataScreen());

      case Routes.importExportDataScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ImportExportDataScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ImportExportDataScreen());

      case Routes.prospectCustomerInvoiceScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ProspectCustomerInvoiceScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ProspectCustomerInvoiceScreen());

      case Routes.clientCustomerInvoiceScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientCustomerInvoiceScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ClientCustomerInvoiceScreen());

      case Routes.taskDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TaskDetailsScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => TaskDetailsScreen());

      case Routes.clientTaskDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientTaskDetailsScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ClientTaskDetailsScreen());

      case Routes.notesTextDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: NotesTextDetailsScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => NotesTextDetailsScreen());

      case Routes.editTextNoteScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditTextNoteScreen(
                  textId: args['textId'],
                  title: args['title'],
                  date: args['date'],
                  description: args['description'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditTextNoteScreen(
                      textId: args['textId'],
                      title: args['title'],
                      date: args['date'],
                      description: args['description'],
                    ));

      case Routes.editTextNoteMainScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditTextNoteMainScreen(
                  textId: args['textId'],
                  title: args['title'],
                  date: args['date'],
                  description: args['description'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditTextNoteMainScreen(
                      textId: args['textId'],
                      title: args['title'],
                      date: args['date'],
                      description: args['description'],
                    ));

      case Routes.editTextNoteClientScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditTextNoteClientScreen(
                  textId: args['textId'],
                  title: args['title'],
                  date: args['date'],
                  description: args['description'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditTextNoteClientScreen(
                      textId: args['textId'],
                      title: args['title'],
                      date: args['date'],
                      description: args['description'],
                    ));

      case Routes.clientNotesTextDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientNotesTextDetailsScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ClientNotesTextDetailsScreen());

      case Routes.notesTextDetailsScreenMain:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: NotesTextDetailsScreenMain(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => NotesTextDetailsScreenMain());

      case Routes.notesVoiceDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: NotesVoiceDetailsScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => NotesVoiceDetailsScreen());

      case Routes.editVoiceNoteScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditVoiceNoteScreen(
                  voiceId: args['voiceId'],
                  voiceTitle: args['voiceTitle'],
                  voiceDate: args['voiceDate'],
                  voiceDesc: args['voiceDesc'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditVoiceNoteScreen(
                      voiceId: args['voiceId'],
                      voiceTitle: args['voiceTitle'],
                      voiceDate: args['voiceDate'],
                      voiceDesc: args['voiceDesc'],
                    ));

      case Routes.editVoiceNoteMainScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditVoiceNoteMainScreen(
                  voiceId: args['voiceId'],
                  voiceTitle: args['voiceTitle'],
                  voiceDate: args['voiceDate'],
                  voiceDesc: args['voiceDesc'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditVoiceNoteMainScreen(
                      voiceId: args['voiceId'],
                      voiceTitle: args['voiceTitle'],
                      voiceDate: args['voiceDate'],
                      voiceDesc: args['voiceDesc'],
                    ));

      case Routes.editVoiceNoteClientScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditVoiceNoteClientScreen(
                  voiceId: args['voiceId'],
                  voiceTitle: args['voiceTitle'],
                  voiceDate: args['voiceDate'],
                  voiceDesc: args['voiceDesc'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditVoiceNoteClientScreen(
                      voiceId: args['voiceId'],
                      voiceTitle: args['voiceTitle'],
                      voiceDate: args['voiceDate'],
                      voiceDesc: args['voiceDesc'],
                    ));

      case Routes.clientNotesVoiceDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientNotesVoiceDetailsScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ClientNotesVoiceDetailsScreen());

      case Routes.notesVoiceDetailsScreenMain:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: NotesVoiceDetailsScreenMain(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => NotesVoiceDetailsScreenMain());

      case Routes.meetingDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: MeetingDetailsScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => MeetingDetailsScreen());

      case Routes.editMeetingScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditMeetingScreen(
                  meetingId: args['meetingId'],
                  name: args['name'],
                  date: args['date'],
                  time: args['time'],
                  location: args['location'],
                  desc: args['desc'],
                  remainder: args['remainder'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditMeetingScreen(
                      meetingId: args['meetingId'],
                      name: args['name'],
                      date: args['date'],
                      time: args['time'],
                      location: args['location'],
                      desc: args['desc'],
                      remainder: args['remainder'],
                    ));

      case Routes.editMeetingClientScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditMeetingClientScreen(
                  meetingId: args['meetingId'],
                  name: args['name'],
                  date: args['date'],
                  time: args['time'],
                  location: args['location'],
                  desc: args['desc'],
                  remainder: args['remainder'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditMeetingClientScreen(
                      meetingId: args['meetingId'],
                      name: args['name'],
                      date: args['date'],
                      time: args['time'],
                      location: args['location'],
                      desc: args['desc'],
                      remainder: args['remainder'],
                    ));

      case Routes.editTaskScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditTaskScreen(
                  taskId: args['taskId'],
                  taskName: args['taskName'],
                  taskDescription: args['taskDescription'],
                  taskDate: args['taskDate'],
                  taskTime: args['taskTime'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditTaskScreen(
                      taskId: args['taskId'],
                      taskName: args['taskName'],
                      taskDescription: args['taskDescription'],
                      taskDate: args['taskDate'],
                      taskTime: args['taskTime'],
                    ));

      case Routes.editTastingStatusScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditTastingStatusScreen(
                  tastingData: args['tastingData'],
                  productList: args['productList'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditTastingStatusScreen(
                      tastingData: args['tastingData'],
                      productList: args['productList'],
                    ));

      case Routes.editTastingMainStatusScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditTastingMainStatusScreen(
                  tastingData: args['tastingData'],
                  productList: args['productList'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditTastingMainStatusScreen(
                      tastingData: args['tastingData'],
                      productList: args['productList'],
                    ));

      case Routes.editTastingStatusClientScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditTastingStatusClientScreen(
                  tastingData: args['tastingData'],
                  productList: args['productList'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditTastingStatusClientScreen(
                      tastingData: args['tastingData'],
                      productList: args['productList'],
                    ));

      case Routes.editTaskClientScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditTaskClientScreen(
                  taskId: args['taskId'],
                  taskName: args['taskName'],
                  taskDescription: args['taskDescription'],
                  taskDate: args['taskDate'],
                  taskTime: args['taskTime'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => EditTaskClientScreen(
                      taskId: args['taskId'],
                      taskName: args['taskName'],
                      taskDescription: args['taskDescription'],
                      taskDate: args['taskDate'],
                      taskTime: args['taskTime'],
                    ));

      case Routes.clientMeetingDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientMeetingDetailsScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ClientMeetingDetailsScreen());
      case Routes.voiceDetailsNew:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: VoiceDetailsNew(
                  voiceName: args['name'],
                  voiceDesc: args['desc'],
                  voiceDate: args['date'],
                  voiceFile: args['file'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => VoiceDetailsNew(
                      voiceName: args['name'],
                      voiceDesc: args['desc'],
                      voiceDate: args['date'],
                      voiceFile: args['file'],
                    ));

      case Routes.tastingDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TastingDetailsScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => TastingDetailsScreen(),
              );

      case Routes.clientTextNoteScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientTextNoteScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ClientTextNoteScreen(),
              );

      case Routes.clientVoiceNoteScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientVoiceNoteScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ClientVoiceNoteScreen(),
              );

      case Routes.clientTastingDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientTastingDetailsScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ClientTastingDetailsScreen(),
              );

      case Routes.clientSalesCreate:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientSalesCreate(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ClientSalesCreate(),
              );

      case Routes.scannerNewScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ScannerNewScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ScannerNewScreen(),
              );

      // case Routes.touchpointDetailsScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: TouchpointDetailsScreen(), settings: settings)
      //       : CupertinoPageRoute(
      //           builder: (context) => TouchpointDetailsScreen());

      // case Routes.editTouchPointScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: EditTouchPointScreen(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => EditTouchPointScreen());

      // case Routes.addTouchpntScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: AddTouchpntScreen(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => AddTouchpntScreen());

      // case Routes.subscriptionScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: SubscriptionScreen(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => SubscriptionScreen());

      // case Routes.touchpointProgressScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: TouchpointProgressScreen(), settings: settings)
      //       : CupertinoPageRoute(
      //           builder: (context) => TouchpointProgressScreen());
      // case Routes.touchpointSummaryScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: TouchpointSummaryScreen(), settings: settings)
      //       : CupertinoPageRoute(
      //           builder: (context) => TouchpointSummaryScreen());

      // case Routes.lessonScreenTwo:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: const LessonScreenTwo(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => const LessonScreenTwo());

      // ignore: unreachable_switch_case
      case Routes.bottomNavBar:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: BottomNavBar(pageNum: args["pageNum"]),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => BottomNavBar(pageNum: args["pageNum"]),
              );

      default:
        return null;
    }
  }
}

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
      : super(
          settings: settings,
          reverseTransitionDuration: const Duration(milliseconds: 1),
          pageBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
          ) {
            return widget;
          },
          transitionDuration: const Duration(milliseconds: 1),
          transitionsBuilder: (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) {
            return FadeTransition(
              opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
              child: child,
            );
          },
        );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
