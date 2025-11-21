// ignore_for_file: non_constant_identifier_names

import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_forget_pass_email/rx.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_forget_pass_otp/rx.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_login/rx.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_login_google/rx.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_registration/rx.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_resend_otp/rx.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_reset_pass/rx.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_signup_otp/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/data/rx_details_meeting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/data/rx_edit_meeting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_edit_text_note/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_edit_voice_note/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_note_text_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_note_text_details/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_note_voice_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_notes_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_text_note_create/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_voice_details/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_notes/data/rx_voice_note_create/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/data/rx_details_task/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/data/rx_edit_task/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/data/rx_create_tasting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/data/rx_edit_tasting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/data/rx_tasting_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/data/rx_tasting_details/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/data/rx_tasting_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/data/rx_activity_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/data/rx_customer_docs_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/data/rx_customers_details/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/data/rx_docs/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/data/rx_docs_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/model/customer_contact_client_details_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/data/rx_create_meeting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/data/rx_meeting_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/data/rx_meeting_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/data/rx_create_task/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/data/rx_task_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/data/rx_task_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/sales/data/rx_sales_create/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/sales/data/rx_sales_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/update_customer/data/model/customer_contact_client_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/update_customer/data/rx_customer_contact_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/inactive/data/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/inactive/model/inactive_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_docs_share/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_scan_a_business_card/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/business_card_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/docs_share_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_edit_text_note/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_edit_voice_note/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_note_text_details/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_voice_details/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/note_text_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/voice_note_details_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/model/meeting_details_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/rx_details_meeting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/rx_edit_meeting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/model/task_details_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/rx_details_task/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/rx_edit_task/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/data/rx_edit_tasting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/data/rx_data_export_seles/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/data/rx_sales_data_details/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/data/rx_salse_create/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/model/sales_sxport_model.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/data/rx_customer_list_client_home/rx.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/data/rx_customer_list_prospect_home/rx.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/data/rx_meeting_home/rx.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/data/rx_task_home/rx.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/data/rx_tasting_home/rx.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/model/customer_list_home_model.dart';
import 'package:thibaudbdx_flutter/features/home/data/rx_meeting_upcomming_list/rx.dart';
import 'package:thibaudbdx_flutter/features/home/data/rx_profile_data/rx.dart';
import 'package:thibaudbdx_flutter/features/home/data/rx_task_upcomming_list/rx.dart';
import 'package:thibaudbdx_flutter/features/home/data/rx_tasting_upcomming_list/rx.dart';
import 'package:thibaudbdx_flutter/features/home/model/profile_data_model.dart';
import 'package:thibaudbdx_flutter/features/home/model/upcomming_meeting_list_model.dart';
import 'package:thibaudbdx_flutter/features/home/model/upcomming_task_list_model.dart';
import 'package:thibaudbdx_flutter/features/home/model/upcomming_tasting_list_model.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_data_export/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_data_import_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_data_import_list/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_delete_product/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_docs_main/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_docs_main_list/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_faq_list/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_get_all_map_show/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_import_data/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_import_data_details/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_main_docs_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_pdf_product/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_support/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_support_list/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_update_profile/rx.dart';
import 'package:thibaudbdx_flutter/features/more/model/all_map_show_model.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_export_model.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_import_details_model.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_import_list_model.dart';
import 'package:thibaudbdx_flutter/features/more/model/faq_list_model.dart';
import 'package:thibaudbdx_flutter/features/more/model/product_dtails_model.dart';
import 'package:thibaudbdx_flutter/features/more/model/product_list_model.dart';
import 'package:thibaudbdx_flutter/features/more/model/product_pdf_model.dart';
import 'package:thibaudbdx_flutter/features/more/model/support_list_model.dart';
import 'package:thibaudbdx_flutter/features/more/model/tag_list_model.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_create_product/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_get_all_product/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_logout/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_new_tag_create/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_product_details/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_tag_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_tag_list/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_tag_update/rx.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_update_password/rx.dart';
import 'package:thibaudbdx_flutter/features/more/model/main_docs_list_model.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_edit_text_note/rx.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_edit_voice_note/rx.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_note_text_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_note_text_details/rx.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_note_voice_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_notes_list_main/rx.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_text_note_create_main/rx.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_voice_details/rx.dart';
import 'package:thibaudbdx_flutter/features/notes_main/data/rx_voice_note_create_main/rx.dart';
import 'package:thibaudbdx_flutter/features/notes_main/model/notes_list_main_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_import_contact/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_import_csv/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_note_text_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_note_voice_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_notes_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_text_note_create/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/data/rx_voice_note_create/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/notes/model/notes_list_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/customer_activity_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/customer_contact_details_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/customer_docs_list_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_activity_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_customer_docs_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_customers_details/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_docs/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_docs_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/model/meeting_list_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/rx_create_meeting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/model/task_list_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/rx_create_task/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/rx_meeting_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/rx_meeting_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/rx_task_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/rx_task_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/data/rx_create_tasting/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/data/rx_tasting_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/data/rx_tasting_details/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/data/rx_tasting_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/model/prospect_tasting_details_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/model/prospect_tasting_list_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/data/rx_sales_create/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/data/rx_sales_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/model/customer_sales_list_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/data/model/customer_contact_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/data/rx_add_contact/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/data/rx_customer_contact_list/rx.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/data/rx_update_contact/rx.dart';
import 'package:thibaudbdx_flutter/features/testing_main/data/rx_create_tasting_main/rx.dart';
import 'package:thibaudbdx_flutter/features/testing_main/data/rx_edit_tasting/rx.dart';
import 'package:thibaudbdx_flutter/features/testing_main/data/rx_tasting_details_main/rx.dart';
import 'package:thibaudbdx_flutter/features/testing_main/data/rx_tasting_list_main/rx.dart';
import 'package:thibaudbdx_flutter/features/testing_main/data/rx_tasting_main_delete/rx.dart';
import 'package:thibaudbdx_flutter/features/testing_main/model/main_tasting_details_model.dart';
import 'package:thibaudbdx_flutter/features/testing_main/model/main_tasting_list_model.dart';

RegisterRX getRegisterRxObj =
    RegisterRX(empty: {}, dataFetcher: BehaviorSubject<Map>());

LoginRx getLoginRxObj = LoginRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

SignUpOtpRX getSignUpOtpRxObj =
    SignUpOtpRX(empty: {}, dataFetcher: BehaviorSubject<Map>());

ResendOtpRX getResendOtpRxObj =
    ResendOtpRX(empty: {}, dataFetcher: BehaviorSubject<Map>());

ForgetPassEmailRx getForgetPassEmailRxObj =
    ForgetPassEmailRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

forgetPassOtpRX getforgetPassOtpRXObj =
    forgetPassOtpRX(empty: {}, dataFetcher: BehaviorSubject<Map>());

ResetPasswordRX getResetPasswordRXObj =
    ResetPasswordRX(empty: {}, dataFetcher: BehaviorSubject<Map>());

UpdatePasswordRX getUpdatePasswordRXObj =
    UpdatePasswordRX(empty: {}, dataFetcher: BehaviorSubject<Map>());

LogoutRx getLogoutRxObj =
    LogoutRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

CreateNewTagRx getCreateNewTagRxObj =
    CreateNewTagRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetTagListRX getGetTagListRXObj = GetTagListRX(
    empty: TagListModel(), dataFetcher: BehaviorSubject<TagListModel>());

TagDeleteRx getTagDeleteRxObj =
    TagDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

UpdateTagRx getUpdateTagApiObj =
    UpdateTagRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

CustomerCreateRx createcustomerApiObj =
    CustomerCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetCustomerContactListRX getGetCustomerContactListRXObj =
    GetCustomerContactListRX(
        empty: CustomerContactModel(),
        dataFetcher: BehaviorSubject<CustomerContactModel>());

GetCustomerContactDetailsListRX getGetCustomerContactDetailsListRXObj =
    GetCustomerContactDetailsListRX(
        empty: CustomerContactDetailsModel(),
        dataFetcher: BehaviorSubject<CustomerContactDetailsModel>());

MeetingrCreateRx getMeetingrCreateRxObj =
    MeetingrCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetMeetingListRX getGetMeetingListRXObj = GetMeetingListRX(
    empty: MeetingListModel(),
    dataFetcher: BehaviorSubject<MeetingListModel>());

MeetingDeleteRx getMeetingDeleteRxObj =
    MeetingDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

TaskCreateRx getTaskCreateRxObj =
    TaskCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetTaskListRX getGetTaskListRXObj = GetTaskListRX(
    empty: TaskListModel(), dataFetcher: BehaviorSubject<TaskListModel>());

TaskDeleteRx getTaskDeleteRxObj =
    TaskDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
AddProductRx addProductRxObj =
    AddProductRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
GetProductlistRX getProductRxObj = GetProductlistRX(
    empty: ProductlistModel(),
    dataFetcher: BehaviorSubject<ProductlistModel>());
GetProductDetailsRX getProductDetailsRxObj = GetProductDetailsRX(
    empty: ProductDetailsModel(),
    dataFetcher: BehaviorSubject<ProductDetailsModel>());
ProductDeleteRx deletProductRxObj =
    ProductDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
ProductPDFRx generateproductpdfRxObj = ProductPDFRx(
    empty: PdfGenerationResponseModel(),
    dataFetcher: BehaviorSubject<PdfGenerationResponseModel>());

CustomerUpdateRx getCustomerUpdateRxObj =
    CustomerUpdateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetCustomerActivityRX getGetCustomerActivityRXObj = GetCustomerActivityRX(
    empty: CustomerActivityModel(),
    dataFetcher: BehaviorSubject<CustomerActivityModel>());

DocsCreateRx getDocsCreateRxObj =
    DocsCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetCustomerDocsListRX getGetCustomerDocsListRXObj = GetCustomerDocsListRX(
    empty: CustomerDocsListModel(),
    dataFetcher: BehaviorSubject<CustomerDocsListModel>());

CustomerDocsDeleteRx getCustomerDocsDeleteRxObj =
    CustomerDocsDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

SalesCreateRx getSalesCreateRxObj =
    SalesCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetCustomerSalesListRX getGetCustomerSalesListRXObj = GetCustomerSalesListRX(
    empty: CustomerSalesListModel(),
    dataFetcher: BehaviorSubject<CustomerSalesListModel>());

TextNoteCreateRx getTextNoteCreateRxObj =
    TextNoteCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

VoiceNoteCreateRx getVoiceNoteCreateRxObj =
    VoiceNoteCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetNotesListListRX getGetNotesListListRXObj = GetNotesListListRX(
    empty: NotesListModel(), dataFetcher: BehaviorSubject<NotesListModel>());

NoteTextDeleteRx getNoteTextDeleteRxObj =
    NoteTextDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

NoteVoiceDeleteRx getNoteVoiceDeleteRxObj =
    NoteVoiceDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetMeetingUpcommingListRX getGetMeetingUpcommingListRXObj =
    GetMeetingUpcommingListRX(
        empty: UpcommigMeetingListModel(),
        dataFetcher: BehaviorSubject<UpcommigMeetingListModel>());

GetMeetingTaskListRX getGetTaskUpcommingListRXObj = GetMeetingTaskListRX(
    empty: UpcommigTaskListModel(),
    dataFetcher: BehaviorSubject<UpcommigTaskListModel>());

GetMeetingTastingListRX getGetTastingUpcommingListRXObj =
    GetMeetingTastingListRX(
        empty: UpcommigTastingListModel(),
        dataFetcher: BehaviorSubject<UpcommigTastingListModel>());

TextNoteCreateMainRx getGetTextNoteCreateMainRxRXObj =
    TextNoteCreateMainRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

VoiceNoteCreateMainRx getGetVoiceNoteCreateMainRxRXObj =
    VoiceNoteCreateMainRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetNotesListMainRX getGetGetNotesListMainRXRXObj = GetNotesListMainRX(
    empty: NoteListMainModel(),
    dataFetcher: BehaviorSubject<NoteListMainModel>());

NoteTextMainDeleteRx getGetNoteTextMainDeleteRxRXObj =
    NoteTextMainDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

NoteVoiceMainDeleteRx getGetNoteVoiceMainDeleteRxRXObj =
    NoteVoiceMainDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetSupportListRX getSupportListRXObj = GetSupportListRX(
    empty: SupportListModel(),
    dataFetcher: BehaviorSubject<SupportListModel>());

GetFaqListRX getFaqListRXObj = GetFaqListRX(
    empty: FaqListModel(), dataFetcher: BehaviorSubject<FaqListModel>());

UserDocsCreateRx UserDocsCreateRxObj =
    UserDocsCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetMainDocsListRX GetMainDocsListRXObj = GetMainDocsListRX(
    empty: MainDocsListModel(),
    dataFetcher: BehaviorSubject<MainDocsListModel>());

MainDocsDeleteRx MainDocsDeleteRxObj =
    MainDocsDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ProspectTastingCreateRx ProspectTastingCreateRxObj =
    ProspectTastingCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetProspectTastingListRX GetProspectTastingListRXObj = GetProspectTastingListRX(
    empty: ProspectTastingListModel(),
    dataFetcher: BehaviorSubject<ProspectTastingListModel>());

GetProspectTastingDetailsRX GetProspectTastingDetailsRXObj =
    GetProspectTastingDetailsRX(
        empty: ProspectTastingDetailsModel(),
        dataFetcher: BehaviorSubject<ProspectTastingDetailsModel>());

TastingDeleteRx TastingDeleteRxObj =
    TastingDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

MainTastingCreateRx MainTastingCreateRxObj =
    MainTastingCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetMainTastingListRX GetMainTastingListRXObj = GetMainTastingListRX(
    empty: MainTastingListModel(),
    dataFetcher: BehaviorSubject<MainTastingListModel>());

GetMainTastingDetailsRX GetMainTastingDetailsRXObj = GetMainTastingDetailsRX(
    empty: MainTastingDetailsModel(),
    dataFetcher: BehaviorSubject<MainTastingDetailsModel>());

TastingDeleteMainRx TastingDeleteMainRxObj =
    TastingDeleteMainRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

UpdateProfileRx UpdateProfileRxObj =
    UpdateProfileRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetProfileDataRX GetProfileDataRXObj = GetProfileDataRX(
    empty: ProfileDataModel(),
    dataFetcher: BehaviorSubject<ProfileDataModel>());

ImportCsvFileRx ImportCsvFileRxObj =
    ImportCsvFileRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ImportContactRx ImportContactRxObj =
    ImportContactRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

//.....................client start.....................
GetCustomerContactClientListRX GetCustomerContactClientListRXObj =
    GetCustomerContactClientListRX(
        empty: CustomerContactClientModel(),
        dataFetcher: BehaviorSubject<CustomerContactClientModel>());

GetCustomerContactClientDetailsRX GetCustomerContactClientDetailsRXObj =
    GetCustomerContactClientDetailsRX(
        empty: CustomerContactClientDetailsModel(),
        dataFetcher: BehaviorSubject<CustomerContactClientDetailsModel>());

MeetingrCreateClientRx MeetingrCreateClientRxObj =
    MeetingrCreateClientRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetClientMeetingListRX GetClientMeetingListRXObj = GetClientMeetingListRX(
    empty: MeetingListModel(),
    dataFetcher: BehaviorSubject<MeetingListModel>());

ClientMeetingDeleteRx ClientMeetingDeleteRxObj =
    ClientMeetingDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ClientTaskCreateRx ClientTaskCreateRxObj =
    ClientTaskCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetClientTaskListRX GetClientTaskListRXObj = GetClientTaskListRX(
    empty: TaskListModel(), dataFetcher: BehaviorSubject<TaskListModel>());

ClientTaskDeleteRx ClientTaskDeleteRxObj =
    ClientTaskDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ClientTextNoteCreateRx ClientTextNoteCreateRxObj =
    ClientTextNoteCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetClientNotesListListRX GetClientNotesListListRXObj = GetClientNotesListListRX(
    empty: NotesListModel(), dataFetcher: BehaviorSubject<NotesListModel>());

ClientNoteTextDeleteRx ClientNoteTextDeleteRxObj =
    ClientNoteTextDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ClientVoiceNoteCreateRx ClientVoiceNoteCreateRxObj =
    ClientVoiceNoteCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ClientNoteVoiceDeleteRx ClientNoteVoiceDeleteRxObj =
    ClientNoteVoiceDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ClientTastingCreateRx ClientTastingCreateRxObj =
    ClientTastingCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetClientTastingListRX GetClientTastingListRXObj = GetClientTastingListRX(
    empty: ProspectTastingListModel(),
    dataFetcher: BehaviorSubject<ProspectTastingListModel>());

GetClientTastingDetailsRX GetClientTastingDetailsRXObj =
    GetClientTastingDetailsRX(
        empty: ProspectTastingDetailsModel(),
        dataFetcher: BehaviorSubject<ProspectTastingDetailsModel>());

ClientTastingDeleteRx ClientTastingDeleteRxObj =
    ClientTastingDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetClientActivityRX GetClientActivityRXObj = GetClientActivityRX(
    empty: CustomerActivityModel(),
    dataFetcher: BehaviorSubject<CustomerActivityModel>());

ClientDocsCreateRx ClientDocsCreateRxObj =
    ClientDocsCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ClientSalesCreateRx ClientSalesCreateRxObj =
    ClientSalesCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetClientSalesListRX GetClientSalesListRXObj = GetClientSalesListRX(
    empty: CustomerSalesListModel(),
    dataFetcher: BehaviorSubject<CustomerSalesListModel>());

GetClientDocsListRX GetClientDocsListRXObj = GetClientDocsListRX(
    empty: CustomerDocsListModel(),
    dataFetcher: BehaviorSubject<CustomerDocsListModel>());

ClientDocsDeleteRx ClientDocsDeleteRxObj =
    ClientDocsDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetInactiveListRX GetInactiveListRXObj = GetInactiveListRX(
    empty: InactiveModel(), dataFetcher: BehaviorSubject<InactiveModel>());

CustomerListHomeRX CustomerListHomeProspectRXObj = CustomerListHomeRX(
    empty: CustomerListHomeModel(),
    dataFetcher: BehaviorSubject<CustomerListHomeModel>());

CustomerListHomeClientRX CustomerListHomeClientRXObj = CustomerListHomeClientRX(
    empty: CustomerListHomeModel(),
    dataFetcher: BehaviorSubject<CustomerListHomeModel>());

MeetingCreateHomeRx MeetingCreateHomeRxObj =
    MeetingCreateHomeRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

TaskCreateHomeRx TaskCreateHomeRxObj =
    TaskCreateHomeRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

TastingCreateHomeRx TastingCreateHomeRxObj =
    TastingCreateHomeRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetCustomerDocsShareRX GetCustomerDocsShareRXObj = GetCustomerDocsShareRX(
    empty: DocsShareModel(), dataFetcher: BehaviorSubject<DocsShareModel>());

GetMeetingDetailsRX GetMeetingDetailsRXObj = GetMeetingDetailsRX(
    empty: MeetingDetailsModel(),
    dataFetcher: BehaviorSubject<MeetingDetailsModel>());

GetMeetingDetailsClientRX GetMeetingDetailsClientRXObj =
    GetMeetingDetailsClientRX(
        empty: MeetingDetailsModel(),
        dataFetcher: BehaviorSubject<MeetingDetailsModel>());

MeetingEditRx MeetingEditRxObj =
    MeetingEditRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

MeetingEditClientRx MeetingEditClientRxObj =
    MeetingEditClientRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetTaskDetailsRX GetTaskDetailsRXObj = GetTaskDetailsRX(
    empty: TaskDetailsModel(),
    dataFetcher: BehaviorSubject<TaskDetailsModel>());

TaskEditRx TaskEditRxObj =
    TaskEditRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetTaskDetailsClientRX GetTaskDetailsClientRXObj = GetTaskDetailsClientRX(
    empty: TaskDetailsModel(),
    dataFetcher: BehaviorSubject<TaskDetailsModel>());

TaskEditClientRx TaskEditClientRxObj =
    TaskEditClientRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetNoteTextDetailsRX GetNoteTextDetailsRXObj = GetNoteTextDetailsRX(
    empty: NoteTextModel(), dataFetcher: BehaviorSubject<NoteTextModel>());

GetNoteTextDetailsClientRX GetNoteTextDetailsClientRXObj =
    GetNoteTextDetailsClientRX(
        empty: NoteTextModel(), dataFetcher: BehaviorSubject<NoteTextModel>());

TextNoteEditRx TextNoteEditRxObj =
    TextNoteEditRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

TextNoteClientEditRx TextNoteClientEditRxObj =
    TextNoteClientEditRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetVoiceDetailsProspectRX GetVoiceDetailsProspectRXObj =
    GetVoiceDetailsProspectRX(
        empty: VoiceNoteDetailsModel(),
        dataFetcher: BehaviorSubject<VoiceNoteDetailsModel>());

VoiceNoteEditRx VoiceNoteEditRxObj =
    VoiceNoteEditRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

VoiceNoteEditClientRx VoiceNoteEditClientRxObj =
    VoiceNoteEditClientRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetVoiceDetailsClientRX GetVoiceDetailsClientRXObj = GetVoiceDetailsClientRX(
    empty: VoiceNoteDetailsModel(),
    dataFetcher: BehaviorSubject<VoiceNoteDetailsModel>());

ProspectTastingEditRx ProspectTastingEditRxObj =
    ProspectTastingEditRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ClientTastingEditRx ClientTastingEditRxObj =
    ClientTastingEditRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ImportDataFileRx ImportDataFileRxObj =
    ImportDataFileRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

DataImportListRX DataImportListRXObj = DataImportListRX(
    empty: DataImportListModel(),
    dataFetcher: BehaviorSubject<DataImportListModel>());

GetDataImportDetailsRX GetDataImportDetailsRXObj = GetDataImportDetailsRX(
    empty: DataImportDetailsModel(),
    dataFetcher: BehaviorSubject<DataImportDetailsModel>());

DataExportRx DataExportRxObj = DataExportRx(
    empty: DataExportModel(), dataFetcher: BehaviorSubject<DataExportModel>());

DataImportDeleteRx DataImportDeleteRxObj =
    DataImportDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

ScanABusinessCardRx ScanABusinessCardRxObj =
    ScanABusinessCardRx(empty: BusinessCardModel(), dataFetcher: BehaviorSubject<BusinessCardModel>());

SalseCreateRx SalseCreateRxObj =
    SalseCreateRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetDataImportDetailsSalesRX GetDataImportDetailsSalesRXObj =
    GetDataImportDetailsSalesRX(
        empty: DataImportDetailsModel(),
        dataFetcher: BehaviorSubject<DataImportDetailsModel>());

SalesDataExportRx SalesDataExportRxObj = SalesDataExportRx(
    empty: SalesExportModel(),
    dataFetcher: BehaviorSubject<SalesExportModel>());

GetAllMapShowRX GetAllMapShowRXObj = GetAllMapShowRX(
    empty: AllMapShowModel(), dataFetcher: BehaviorSubject<AllMapShowModel>());

SupportRx SupportRxObj =
    SupportRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetNoteTextDetailsMainRX GetNoteTextDetailsMainRXObj = GetNoteTextDetailsMainRX(
    empty: NoteTextModel(), dataFetcher: BehaviorSubject<NoteTextModel>());

TextNoteEditMainRx TextNoteEditMainRxObj =
    TextNoteEditMainRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

GetVoiceDetailsMainRX GetVoiceDetailsMainRXObj = GetVoiceDetailsMainRX(
    empty: VoiceNoteDetailsModel(),
    dataFetcher: BehaviorSubject<VoiceNoteDetailsModel>());

VoiceNoteMainEditRx VoiceNoteMainEditRxObj =
    VoiceNoteMainEditRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

MainTastingEditRx MainTastingEditRxObj =
    MainTastingEditRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

LoginGoogleRx LoginGoogleRxObj =
    LoginGoogleRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
