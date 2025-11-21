// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/data/model/customer_contact_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/update_customer/data/rx_customer_contact_list/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetCustomerContactListRX
    extends RxResponseInt<CustomerContactModel> {
  final api = GetCustomerContactApi.instance;

  GetCustomerContactListRX({required super.empty, required super.dataFetcher});

  ValueStream get allCustomerListStream => dataFetcher.stream;

  Future<void> getAllCustomerList() async {
    try {
      CustomerContactModel data = await api.getAllCustomerList();
      handleSuccessWithReturn(data);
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
