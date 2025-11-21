// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/sales/data/rx_sales_create/api.dart';
 
import '../../../../../../../networks/rx_base.dart';

final class ClientSalesCreateRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = clientSalesCreateApi.instance;

  ClientSalesCreateRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> clientSalesCreate({
    required String Customer_id,
    required String Price,
    required String Date,
    required String status,
  }) async {
    try {
      final data = await api.clientSalesCreate(
        customer_id: Customer_id,
        price: Price,
        date: Date,
        Status: status,
      );

      log('Success is here : $data');

      // ToastUtil.showShortToast("Create sales successful");

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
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
