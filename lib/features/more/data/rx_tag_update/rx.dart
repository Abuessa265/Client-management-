import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/more/data/rx_tag_update/api.dart';

import '../../../../../../networks/rx_base.dart';

final class UpdateTagRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = UpdateTagApi.instance;

  UpdateTagRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> updateTag({
    required int id,
    required String name,
    required String color,
  }) async {
    try {
      final data = await api.updateTag(
        id: id,
        name: name,
        color: color,
      );
      log('Update Success : $data');

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      log('Error update is here : ${error.toString()}');
      return handleErrorWithReturn(error);
    }
  }

  @override
  // handleSuccessWithReturn(data) async {
  //   totalDataClean();

  //   String? accessToken = data['token'];

  //   await appData.write(kKeyIsLoggedIn, true);
  //   await appData.write(kKeyAccessToken, accessToken);

  //   String token = appData.read(kKeyAccessToken);
  //   dataFetcher.sink.add(data);

  //   DioSingleton.instance.update(token);

  //   return data;

  //   // dataFetcher.sink.add(data);
  //   // return data;
  // }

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
