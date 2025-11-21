// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_meeting/data/rx_edit_meeting/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class MeetingEditRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = meetingEditApi.instance;

  MeetingEditRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> meetingEdit({
    required String meetingId,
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
      final data = await api.meetingEdit(
        meetingId: meetingId,
        customer_id: customer_id,
        name: name,
        description: description,
        location: location,
        date: date,
        time: time,
        reminder: reminder,
        reminder_time: reminder_time,
      );

      // log('Success is here : $data');

      // ToastUtil.showShortToast("Edit meeting successful");

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      log('Error catch is here : ${error.toString()}');
      handleErrorWithReturn(error);
      return false;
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
