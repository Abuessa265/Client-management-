import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/data/rx_tasting_delete/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class TastingDeleteRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = TastingDeleteApi.instance;

  TastingDeleteRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> tastingDelete(int productId, int customerId) async {
    try {
      final data = await api.tastingDelete(
          productId = productId, customerId = customerId);
      // log('Data is here : $data');

      // ToastUtil.showShortToast('Tasting deleted successfully');

      handleSuccessWithReturn(data as Map);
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
