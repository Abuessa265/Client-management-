// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_meeting/data/rx_create_meeting/api.dart';
 
import '../../../../../../../../networks/rx_base.dart';

final class MeetingrCreateClientRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = meetingCreateClientApi.instance;

  MeetingrCreateClientRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> meetingCreateClient({
    required String customer_id,
    required String name,
    required String description,
    required String location,
    required String date,
    required String time,
    required bool reminder,
    required int reminder_time,
  }) async {
    try {
      final data = await api.meetingCreateClient(
        customer_id: customer_id,
        name: name,
        description: description,
        location: location,
        date: date,
        time: time,
        reminder: reminder,
        reminder_time: reminder_time,
      );

      log('Success is here : $data');

      // ToastUtil.showShortToast("Create meeting successful");

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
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
