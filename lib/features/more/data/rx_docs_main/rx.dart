// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_docs_main/api.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';

import '../../../../../../networks/rx_base.dart';

final class UserDocsCreateRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = userDocsCreateApi.instance;

  UserDocsCreateRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> UserDocCreate({
    required List<File>? file,
  }) async {
    try {
      final data = await api.userDocsCreate(
        file: file,
      );

      // ToastUtil.showShortToast("Create user docs successful");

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
