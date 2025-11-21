// // ignore_for_file: non_constant_identifier_names

// import 'dart:developer';

// import 'package:dio/dio.dart';
// import 'package:rxdart/rxdart.dart';
// import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_import_contact/api.dart';
// import 'package:thibaudbdx_flutter/helpers/toast.dart';

// import '../../../../../../../networks/rx_base.dart';

// final class ImportContactRx extends RxResponseInt<Map> {
//   String? errorMessage;
//   final api = prospectContactAddApi.instance;

//   ImportContactRx({required super.empty, required super.dataFetcher});

//   ValueStream get getFileData => dataFetcher.stream;

//   Future<bool> importContact({
//     required String owner_name,
//     required String phone,
//   }) async {
//     try {
//       final data = await api.contactAdd(ownerName: owner_name, Phone: phone);

//       ToastUtil.showShortToast("Create Contact successful");

//       handleSuccessWithReturn(data);
//       return true;
//     } catch (error) {
//       log('Error catch is here : ${error.toString()}');
//       ToastUtil.showShortToast("Error here ");
//       return handleErrorWithReturn(error);
//     }
//   }

//   @override
//   handleErrorWithReturn(error) {
//     if (error is DioException) {
//       if (error.response!.statusCode == 400) {
//         errorMessage = error.response!.data['message'];
//       } else if (error.response!.data['code'] == 403) {
//         errorMessage = error.response!.data['message'];
//       } else {
//         errorMessage = error.response!.data['message'];
//       }
//     }
//     // log(error.toString());
//     dataFetcher.sink.addError(error);
//     return false;
//   }
// }
