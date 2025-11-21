// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/data/rx_customer_list_client_home/api.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/model/customer_list_home_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class CustomerListHomeClientRX
    extends RxResponseInt<CustomerListHomeModel> {
  final api = CustomerListClientHomeApi.instance;

  CustomerListHomeClientRX({required super.empty, required super.dataFetcher});

  ValueStream get allCustomerListHomeClientStream => dataFetcher.stream;

  Future<void> getCustomerListClientHome() async {
    try {
      CustomerListHomeModel data = await api.getCustomerListClientHome();
      // ToastUtil.showShortToast('Home List Client show successfull');
      handleSuccessWithReturn(data);
    } catch (error) {
      ToastUtil.showShortToast('Home List Client show unsuccessfull');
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
