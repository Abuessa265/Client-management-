import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_main_docs_delete/api.dart';
 import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../networks/rx_base.dart';

final class MainDocsDeleteRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = MainDocsDeleteApi.instance;

  MainDocsDeleteRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> mainDocsDelete(int docId) async {
    try {
      final data = await api.mainDocsDelete(docId = docId);
      // log('Data is here : $data');

      // ToastUtil.showShortToast('Docs main deleted successfully');

      handleSuccessWithReturn(data as Map);
      return true;
    } catch (error) {
      ToastUtil.showShortToast('Docs main deleted unsuccessfully');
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
