import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/constants/update_customer.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_logout/api.dart';
import 'package:thibaudbdx_flutter/helpers/di.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/stream_cleaner.dart';

import '../../../../../../networks/rx_base.dart';

final class LogoutRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = LogoutApi.instance;

  LogoutRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> logout() async {
    try {
      final success = await api.logout();

      if (success) {
        log('Logout Successful');
        await handleSuccessWithReturn({'message': 'Logout success'});
        appData.write(kKeyAccessToken, null);
        return true;
      } else {
        throw Exception('Logout failed');
      }
    } catch (error) {
      log('Logout Error   : ${error.toString()}');
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(data) async {
    totalDataClean();

    // Clear session info
    await appData.remove(kKeyIsLoggedIn);

    await appData.remove(kKeyAccessToken);
    log('jahid ${appData.read(kKeyAccessToken)}');

    // Remove auth token from Dio
    DioSingleton.instance.clear();

    dataFetcher.sink.add(data);

    return data;

    // dataFetcher.sink.add(data);
    // return data;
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
