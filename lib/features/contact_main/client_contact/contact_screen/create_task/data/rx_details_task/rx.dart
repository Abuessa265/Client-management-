// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/create_task/data/rx_details_task/api.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/model/task_details_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetTaskDetailsClientRX extends RxResponseInt<TaskDetailsModel> {
  final api = GetTaskDetailsClientApi.instance;

  GetTaskDetailsClientRX({required super.empty, required super.dataFetcher});

  ValueStream get allMTaskDetailsClientStream => dataFetcher.stream;

  Future<bool> getAllTaskDetailsClient(String taskId, String customerId) async {
    try {
      TaskDetailsModel data =
          await api.getTaskDetailsClient(taskId, customerId);
      handleSuccessWithReturn(data);

      // ToastUtil.showShortToast("Task Details show successful client ");
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["error"]);
      } else if (error.response!.statusCode == 401) {
        // NavigationService.popAndReplace(Routes.newScreen);
      } else {
        ToastUtil.showShortToast(error.response!.data["error"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
