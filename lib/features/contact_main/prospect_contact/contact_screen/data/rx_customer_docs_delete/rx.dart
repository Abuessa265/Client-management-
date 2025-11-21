import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_customer_docs_delete/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../../networks/rx_base.dart';

final class CustomerDocsDeleteRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = CustomerDocsDeleteApi.instance;

  CustomerDocsDeleteRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> docsDelete(int docId, int customerId) async {
    try {
      final data =
          await api.customerDocsDelete(docId = docId, customerId = customerId);

      // log('Data is here : $data');
      // ToastUtil.showShortToast('Docs deleted successfully');

      handleSuccessWithReturn(data as Map);
      return true;
    } catch (error) {
      ToastUtil.showShortToast('Docs deleted unsuccessfully');
      log('Error catch is here : ${error.toString()}');
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        errorMessage = error.response!.data['message'];
      } else if (error.response!.data['code'] == 403) {
        errorMessage = error.response!.data['message'];
      } else {
        errorMessage = error.response!.data['message'];
      }
    }
    // log(error.toString());
    dataFetcher.sink.addError(error);
    return false;
  }
}
