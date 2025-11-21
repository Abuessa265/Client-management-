// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/update_customer/data/model/customer_contact_client_model.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/update_customer/data/rx_customer_contact_list/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetCustomerContactClientListRX
    extends RxResponseInt<CustomerContactClientModel> {
  final api = GetCustomerContactClientApi.instance;

  GetCustomerContactClientListRX(
      {required super.empty, required super.dataFetcher});

  ValueStream get allCustomerListStream => dataFetcher.stream;

  Future<void> getAllCustomerClientList() async {
    try {
      CustomerContactClientModel data = await api.getAllCustomerClientList();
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
