import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/data/rx_meeting_delete/api.dart';

import '../../../../../../../../networks/rx_base.dart';

final class ClientMeetingDeleteRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = ClientMeetingDeleteApi.instance;

  ClientMeetingDeleteRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> clientMeetingDelete(int meetId, int customerId) async {
    try {
      final data = await api.clientMeetingDelete(
          meetId = meetId, customerId = customerId);
      // log('Data is here : $data');

      // ToastUtil.showShortToast('Meeting deleted successfully');

      handleSuccessWithReturn(data as Map);
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      return handleErrorWithReturn(error);
    }
  }

  // @override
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
