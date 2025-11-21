// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/data/rx_customer_list_prospect_home/api.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/model/customer_list_home_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class CustomerListHomeRX extends RxResponseInt<CustomerListHomeModel> {
  final api = CustomerListHomeApi.instance;

  CustomerListHomeRX({required super.empty, required super.dataFetcher});

  ValueStream get allCustomerListHomeStream => dataFetcher.stream;

  Future<void> getCustomerListHome() async {
    try {
      CustomerListHomeModel data = await api.getCustomerListHome();
      // ToastUtil.showShortToast('Home List show successfull');
      handleSuccessWithReturn(data);
    } catch (error) {
      ToastUtil.showShortToast('Home List show unsuccessfull');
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
