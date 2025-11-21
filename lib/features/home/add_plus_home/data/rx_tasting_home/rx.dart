// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/home/add_plus_home/data/rx_tasting_home/api.dart';

import '../../../../../../../../networks/rx_base.dart';

final class TastingCreateHomeRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = TastingCreateHomeApi.instance;

  TastingCreateHomeRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> tastingCreateHome({
    required String customer_id,
    required String name,
    required String description,
    required String date,
    required String time,
    required List<dynamic> ProductId,
  }) async {
    try {
      final data = await api.tastingCreateHome(
          customer_id: customer_id,
          name: name,
          description: description,
          date: date,
          time: time,
          ProductId: ProductId);

      // ToastUtil.showShortToast("Create tasting successful");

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
