import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_task/data/model/task_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetClientTaskListApi {
  static final GetClientTaskListApi _singleton =
      GetClientTaskListApi._internal();
  GetClientTaskListApi._internal();
  static GetClientTaskListApi get instance => _singleton;

  Future<TaskListModel> getAllClientTaskList(int customerId) async {
    try {
      final data = {
        "customerId": customerId,
      };
      Response response =
          await getHttp(Endpoints.clientTaskList(customerId), data);

      if (response.statusCode == 200) {
        final data = TaskListModel.fromRawJson(json.encode(response.data));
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
