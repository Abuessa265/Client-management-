import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/constants/update_customer.dart';
import 'package:thibaudbdx_flutter/features/auth/data/rx_registration/api.dart';
import 'package:thibaudbdx_flutter/helpers/di.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/stream_cleaner.dart';

import '../../../../../../networks/rx_base.dart';

final class RegisterRX extends RxResponseInt<Map> {
  String? errorMessage;
  final api = RegisterApi.instance;

  RegisterRX({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String confPassword,
  }) async {
    try {
      Map data = await api.register(
          email: email,
          password: password,
          name: name,
          confirmPassword: confPassword);
      log('Error is here : $data');

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(data) async {
    totalDataClean();

    String? accessToken = data['token'];

    await appData.write(kKeyIsLoggedIn, true);
    await appData.write(kKeyAccessToken, accessToken);

    String token = appData.read(kKeyAccessToken);

    dataFetcher.sink.add(data);
    DioSingleton.instance.update(token);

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
