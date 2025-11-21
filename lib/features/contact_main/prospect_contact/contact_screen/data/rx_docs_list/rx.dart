// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/customer_docs_list_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_docs_list/api.dart';

import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetCustomerDocsListRX extends RxResponseInt<CustomerDocsListModel> {
  final api = CustomerDocsListApi.instance;

  GetCustomerDocsListRX({required super.empty, required super.dataFetcher});

  ValueStream get allCustomerDocsListStream => dataFetcher.stream;

  Future<bool> getAllCustomerDocsList(int customerId) async {
    try {
      CustomerDocsListModel data = await api.getCustomerDocsList(customerId);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["error"]);
      } else if (error.response!.statusCode == 401) {
        // NavigationService.popAndReplace(Routes.newScreen);
      } else {
        ToastUtil.showShortToast(error.response!.data["error"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
