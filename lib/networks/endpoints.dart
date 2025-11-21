// ignore_for_file: constant_identifier_names, unnecessary_string_interpolations, non_constant_identifier_names

// const String url = String.fromEnvironment("BASE_URL");
// const String url = "https://thibaudbdx.softvencefsd.xyz/api";
// const String url = "https://admin.winecrm.app/api";
// const String url = "https://81289690bb09.ngrok-free.app/api";
const String url = "https://admin.winecrm.app/api";
// ignore: unnecessary_brace_in_string_interps
const String imageUrl = "${url}";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

// final class PaymentGateway {
//   PaymentGateway._();
//   static String gateway(String orderId) =>  "https://demo.vivapayments.com/web/checkout?ref={$orderId}";
// }

final class Endpoints {
  Endpoints._();
  //backend_url
  //New
  // static String signUp() => "/api/register";
  static String register() => "/auth/register";
  static String logIn() => "/auth/login";
  static String signUpOtp() => "/auth/verify-email";
  static String resendOtp() => "/auth/resend-otp";
  static String forgetPassEmail() => "/auth/forget-password";
  static String forgetPassVerifyOtp() => "/auth/verify-otp";
  static String resetPassword() => "/auth/reset-password";
  static String userUpdatePassword() => "/auth/update-password";
  static String logout() => "/auth/logout";
  static String newTagCreate() => "/tag-create";
  static String tagList() => "/tag-list";
  static String tagDelete(int tagId) => "/tag-destroy/$tagId";
  static String tagUpdate(int tagId) => "/tag-update/$tagId";
  static String customerCreate() => "/customer-create";
  static String customerList() => "/customer-list";
  static String customerClientList() => "/client-customer-list";
  static String customerDetails(int customerId) =>
      "/customer-details/$customerId";
  static String customerClientDetails(int customerId) =>
      "/client-customer-details/$customerId";
  static String meetingCreate() => "/meeting-create";
  static String meetingCreateClient() => "/client-meeting-create";
  static String meetingList(int meetId) => "/meeting-list?customer_id=$meetId";
  static String clientMeetingList(int meetId) =>
      "/client-meeting-list/?customer_id=$meetId";
  static String meetingDelete(int meetId, int customerId) =>
      "/meeting-destroy/$meetId?customer_id=$customerId";

  static String clientMeetingDelete(int meetId, int customerId) =>
      "/client-meeting-destroy/$meetId?customer_id=$customerId";

  static String taskCreate() => "/task-create";
  static String clientTaskCreate() => "/client-task-create";

  static String taskList(int customerId) =>
      "/task-list?customer_id=$customerId";

  static String clientTaskList(int customerId) =>
      "/client-task-list/?customer_id=$customerId";

  static String productDetails(int ProductId) => "/product-details/$ProductId";
  static String creatproduct() => "/product-create";
  static String deletproduct(int ProductId) => "/product-destroy/$ProductId";
  static String generateproductpdf(int ProductId) =>
      "/product-pdf-generate/$ProductId";

  static String getallproduct() => "/product-list";

  static String taskDelete(int taskId, int customerId) =>
      "/task-destroy/$taskId?customer_id=$customerId";

  static String clientTaskDelete(int taskId, int customerId) =>
      "/client-task-destroy/$taskId?customer_id=$customerId";

  static String customerUpdate(int customerId) =>
      "/customer-update/$customerId";

  static String customerActivity(int customerId) {
    return "/activity-list?customer_id=$customerId";
  }

  static String inactiveList() => "/inactive-list";

  static String clientActivity(int customerId) =>
      "/client-activity-list?customer_id=$customerId";

  static String docsCreate() => "/document-create";
  static String clientDocsCreate() => "/client-document-create";
  static String docsList(int customerId) =>
      "/document-list/?customer_id=$customerId";

  static String clientDocsList(int customerId) =>
      "/client-document-list?customer_id=$customerId";

  static String deleteCustomerDocs(int docId, int customerId) =>
      "/document-destroy/$docId?customer_id=$customerId";

  static String deleteClientDocs(int docId, int customerId) =>
      "/client-document-destroy/$docId?customer_id=$customerId";

  static String salesCreate() => "/prospect-sales-create";
  static String clientSalesCreate() => "/client-sales-create";

  static String salesList(int customerId) =>
      "/prospect-sales-list?customer_id=$customerId";

  static String clientSalesList(int customerId) =>
      "/client-sales-list?customer_id=$customerId";

  static String textNote() => "/prospect-notes-create";
  static String clientTextNote() => "/client-notes-create";
  static String voiceNoteCreate() => "/voice-create";
  static String clientVoiceNoteCreate() => "/client-voice-create";
  static String NotesList(int customerId) =>
      "/prospect-notes-list?customer_id=$customerId";

  static String ClientNotesList(int customerId) =>
      "/client-notes-list?customer_id=$customerId";

  static String noteTextDelete(int notesTextId, int customerId) =>
      "/prospect-notes-destroy/$notesTextId?customer_id=$customerId";

  static String clientNoteTextDelete(int notesTextId, int customerId) =>
      "/client-notes-destroy/$notesTextId?customer_id=$customerId";

  static String noteVoiceDelete(int notesVoiceId, int customerId) =>
      "/voice-destroy/$notesVoiceId?customer_id=$customerId";

  static String clientNoteVoiceDelete(int notesVoiceId, int customerId) =>
      "/client-voice-destroy/$notesVoiceId?customer_id=$customerId";

  static String upcommigMeeting() => "/upcommig-meeting";
  static String upcommigTask() => "/upcomming-task";
  static String upcommigTasting() => "/upcoming-tasting";

  static String textNoteMain() => "/user-notes-create";
  static String voiceNoteCreateMain() => "/user-voice/note-create";
  static String noteListMain() => "/user-notes-list";
  static String noteTextMainDelete(int txtId) => "/user-notes-destroy/$txtId";
  static String voiceTextMainDelete(int voiceId) =>
      "/user-voice/note-destroy/$voiceId";

  static String userSupportList() => "/user-list-support";
  static String userFaqList() => "/user-list-faq";
  static String userDocsCreate() => "/user-docs-create";
  static String userDocsList() => "/user-docs-list";
  static String userDocsDelete(int docsId) => "/user-docs-destroy/$docsId";
  static String prospectTestingCreate() => "/tasting-create";
  static String clientTestingCreate() => "/client-tasting-create";
  static String prospectTestingList(int customerId) =>
      "/tasting-list/?customer_id=$customerId";

  static String clientTestingList(int customerId) =>
      "/client-tasting-list/?customer_id=$customerId";

  static String prospectTestingDetails(int productId, int customerId) =>
      "/tasting-details/$productId?customer_id=$customerId";

  static String clientTestingDetails(int productId, int customerId) =>
      "/client-tasting-details/$productId?customer_id=$customerId";

  static String prospectTestingDelete(int productId, int customerId) =>
      "/tasting-destroy/$productId?customer_id=$customerId";

  static String clientTestingDelete(int productId, int customerId) =>
      "/client-tasting-destroy/$productId?customer_id=$customerId";

  static String mainTestingCreate() => "/user-tasting-create";
  static String mainTestingList() => "/user-tasting-list";
  static String mainTestingDetails(int tastingId) =>
      "/user-tasting-details/$tastingId";

  static String mainTestingDelete(int tastingId) =>
      "/user-tasting-destroy/$tastingId";

  static String updateProfile() => "/auth/update-profile";
  static String updateProfileData() => "/auth/user-info";
  static String importCsv() => "/import-customers";
  static String importData() => "/sales-person/import";
  static String importContact() => "/import-form-contact";

  // static String customerListHomeProspect() =>
  //     "/customer-list/type?contact_type=prospect";

  static String customerListHomeProspect() => "/customer-list/type";

  static String customerListHomeClient() =>
      "/customer-list/type?contact_type=customer";

  static String createMeetingHome() => "/meeting-create-home";
  static String createTaskHome() => "/task-create-home";
  static String createTastingHome() => "/tasting-create-home";
  static String docShareProspectClient(int docId, int customerId) =>
      "/share/client-docs/$docId?customer_id=$customerId";

  static String editMeetingProspect(
          {required String meetingId, required String customerId}) =>
      "/meeting-update/$meetingId?customer_id=$customerId";

  static String editMeetingClient(
          {required String meetingId, required String customerId}) =>
      "/client-meeting-update/$meetingId?customer_id=$customerId";

  static String detailsMeetingProspect(
          {required String meetingId, required String customerId}) =>
      "/meeting-details/$meetingId?customer_id=$customerId";

  static String detailsMeetingClient(
          {required String meetingId, required String customerId}) =>
      "/client-meeting-details/$meetingId?customer_id=$customerId";

  static String detailsTaskProspect(
          {required String taskId, required String customerId}) =>
      "/task-details/$taskId?customer_id=$customerId";

  static String editTaskProspect(
          {required String taskId, required String customerId}) =>
      "/task-update/$taskId?customer_id=$customerId";

  static String taskDetailsClient(
          {required String taskId, required String customerId}) =>
      "/client-task-details/$taskId?customer_id=$customerId";

  static String editTaskClient(
          {required String taskId, required String customerId}) =>
      "/client-task-update/$taskId?customer_id=$customerId";

  static String detailsTextNoteProspect(
          {required String textId, required String customerId}) =>
      "/prospect-notes-details/$textId?customer_id=$customerId";

  static String detailsTextNoteClient(
          {required String textId, required String customerId}) =>
      "/client-notes-details/$textId?customer_id=$customerId";

  static String editTextNoteProspect(
          {required String textId, required String customerId}) =>
      "/prospect-notes-update/$textId?customer_id=$customerId";

  static String editTextNoteClient(
          {required String textId, required String customerId}) =>
      "/client-notes-update/$textId?customer_id=$customerId";

  static String detailsVoiceNoteProspect(
          {required String voiceId, required String customerId}) =>
      "/voice-details/$voiceId?customer_id=$customerId";

  static String editVoiceNoteProspect({required String voiceId}) =>
      "/voice-update/$voiceId";

  static String editVoiceNoteClient({required String voiceId}) =>
      "/client-voice-update/$voiceId";

  static String detailsVoiceNoteClient(
          {required String voiceId, required String customerId}) =>
      "/client-voice-details/$voiceId?customer_id=$customerId";

  static String editTastingProspect({required String tastingId}) =>
      "/tasting-update/$tastingId";

  static String editTastingClient({required String tastingId}) =>
      "/client-tasting-update/$tastingId";

  static String scanBusinessCard() => "/import-form-card";
  static String dataImportList() => "/sales-person-info-list";

  static String importDataDetails({required String slug}) =>
      "/sales-person-info-details/$slug";

  static String dataExport({required String slug}) =>
      "/sales-person-info/export/$slug";

  static String dataExportDelete({required String slug}) =>
      "/sales-person-info/delete/$slug";

  static String scanABusinessCard() => "/import-form-card";
  static String salseCreateFile() => "/sales-import";
  static String salesDetailsProspect(int tastingId) =>
      "/sales-list?customer_id=$tastingId";

  static String salesExport(int tastingId) =>
      "/sales-export?customer_id=$tastingId";

  static String allMapShow() => "/contact-map-location";
  static String support() => "/user-support";
  static String userNotesText(String id) => "/user-notes-details/$id";
  static String userNotesTextEdit(String id) => "/user-notes-update/$id";
  static String userNotesVoiceEdit(String id) => "/user-voice/note-details/$id";
  static String userNotesVoiceMainEdit(String id) =>
      "/user-voice/note-update/$id";
  static String userTastingMainEdit(String tastingId) =>
      "/user-tasting-update/$tastingId";

  static String googleLogin() => "/auth/socialite-login";
}
