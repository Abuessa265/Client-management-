// ignore_for_file: non_constant_identifier_names

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/rx_edit_task/api.dart';

import '../../../../../../../networks/rx_base.dart';

final class TaskEditRx extends RxResponseInt<Map> {
  String? errorMessage;
  final api = taskEditApi.instance;

  TaskEditRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> taskEdit({
    required String taskId,
    required String customer_id,
    required String name,
    required String description,
    required String date,
    required String time,
  }) async {
    try {
      final data = await api.taskEdit(
        taskId: taskId,
        customer_id: customer_id,
        name: name,
        description: description,
        date: date,
        time: time,
      );

      // log('Success is here : $data');

      // ToastUtil.showShortToast("Edit task successful");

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
