import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_forget_pass_email/api.dart';

import '../../../../../../networks/rx_base.dart';

final class ForgetPassEmailRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = ForgetPassEmailApi.instance;

  ForgetPassEmailRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> forgetEmail({
    required String email,
  }) async {
    try {
      final data = await api.forgetEmail(
        email: email,
      );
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
