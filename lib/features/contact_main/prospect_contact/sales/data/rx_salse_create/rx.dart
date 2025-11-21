// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/data/rx_salse_create/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../../networks/rx_base.dart';

final class SalseCreateRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = salseCreateFileApi.instance;

  SalseCreateRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> salseCreateData({
    required String customer_id,
    required File? file,
  }) async {
    try {
      final data = await api.salseCreateData(
        csvFile: file,
        customer_id: customer_id,
      );

      // ToastUtil.showShortToast("Import data file upload successful");

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      ToastUtil.showShortToast("Error here");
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
