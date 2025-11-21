import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_data_import_delete/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class DataImportDeleteRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = DataImportDeleteApi.instance;

  DataImportDeleteRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> tastingDelete(String slug) async {
    try {
      final data = await api.dataImportDelete(slug);
      // log('Data is here : $data');
      // ToastUtil.showShortToast('Data import deleted successfully');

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
