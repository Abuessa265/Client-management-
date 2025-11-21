import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_signup_otp/api.dart';

import '../../../../../../networks/rx_base.dart';

final class SignUpOtpRX extends RxResponseInt<Map> {
  String? errorMessage;

  final api = SignUpOtpApi.instance;

  SignUpOtpRX({
    required super.empty,
    required super.dataFetcher,
  });

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> signupotp({
    required String otp,
    required String email,
  }) async {
    try {
      final data = await api.signupotp(email: email, otp: otp);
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
