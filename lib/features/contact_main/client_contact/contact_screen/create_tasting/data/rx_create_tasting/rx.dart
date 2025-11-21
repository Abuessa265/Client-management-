// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_tasting/data/rx_create_tasting/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../../../networks/rx_base.dart';

final class ClientTastingCreateRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = clientTastingCreateApi.instance;

  ClientTastingCreateRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> clientTastingCreate({
    required int customer_id,
    required String Name,
    required String Date,
    required String Time,
    required String Description,
    required List<dynamic> ProductId,
  }) async {
    try {
      final data = await api.clientTastingCreate(
        Customer_id: customer_id,
        Name: Name,
        Date: Date,
        Time: Time,
        Description: Description,
        ProductId: ProductId,
      );

      // log('Success is here : $data');
      // ToastUtil.showShortToast('Client tasting created successfull');

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      ToastUtil.showShortToast('Client tasting created unsuccessfull');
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
