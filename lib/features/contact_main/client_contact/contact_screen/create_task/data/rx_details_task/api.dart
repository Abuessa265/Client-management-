import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/model/task_details_model.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';

import '/networks/endpoints.dart';

final class GetTaskDetailsClientApi {
  static final GetTaskDetailsClientApi _singleton = GetTaskDetailsClientApi._internal();
  GetTaskDetailsClientApi._internal();
  static GetTaskDetailsClientApi get instance => _singleton;

  Future<TaskDetailsModel> getTaskDetailsClient(
      String taskId, String customerId) async {
    try {
      Response response = await getHttp(
          Endpoints.taskDetailsClient(taskId: taskId, customerId: customerId));

      if (response.statusCode == 200) {
        final data = TaskDetailsModel.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
