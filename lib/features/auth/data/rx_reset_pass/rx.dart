import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_reset_pass/api.dart';

import '../../../../../../networks/rx_base.dart';

final class ResetPasswordRX extends RxResponseInt<Map> {
  String? errorMessage;
  final api = ResetPasswordApi.instance;

  ResetPasswordRX({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> resetpassword({
    required String email,
    required String password,
    // ignore: non_constant_identifier_names
    required String password_confirmation,
  }) async {
    try {
      Map data = await api.resetpassword(
          email: email,
          password: password,
          password_confirmation: password_confirmation);
      log('Error is here : $data');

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
