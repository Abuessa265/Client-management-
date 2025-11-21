// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/testing_main/data/rx_create_tasting_main/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../networks/rx_base.dart';

final class MainTastingCreateRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = mainTastingCreateApi.instance;

  MainTastingCreateRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> mainTastingCreate({
    required String Name,
    required String Date,
    required String Time,
    required String Description,
    required List<dynamic> ProductId,
  }) async {
    try {
      final data = await api.mainTastingCreate(
        Name: Name,
        Date: Date,
        Time: Time,
        Description: Description,
        ProductId: ProductId,
      );

      log('Success is here : $data');
      // ToastUtil.showShortToast('Main tasting created successfull');

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      ToastUtil.showShortToast('Main tasting created unsuccessfull');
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
