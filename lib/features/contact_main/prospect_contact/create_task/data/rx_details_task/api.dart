import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/model/task_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetTaskDetailsApi {
  static final GetTaskDetailsApi _singleton = GetTaskDetailsApi._internal();
  GetTaskDetailsApi._internal();
  static GetTaskDetailsApi get instance => _singleton;

  Future<TaskDetailsModel> getTaskDetails(
      String taskId, String customerId) async {
    try {
      Response response = await getHttp(Endpoints.detailsTaskProspect(
          taskId: taskId, customerId: customerId));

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
