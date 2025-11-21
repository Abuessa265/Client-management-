import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_support/api.dart';
import 'package:thibaudbdx_flutter/networks/stream_cleaner.dart';

import '../../../../../../networks/rx_base.dart';

final class SupportRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = SupportApi.instance;

  SupportRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> support({
    required String name,
    required String email,
    required String content,
  }) async {
    try {
      final data =
          await api.support(name: name, email: email, content: content);
      // log('Error is here : $data');

      handleSuccessWithReturn(data);
      // ToastUtil.showShortToast('Support sent successfully');
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(data) async {
    totalDataClean();

    return data;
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
