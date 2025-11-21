import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/home/model/upcomming_task_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class UpcommingTaskListApi {
  static final UpcommingTaskListApi _singleton =
      UpcommingTaskListApi._internal();
  UpcommingTaskListApi._internal();

  static UpcommingTaskListApi get instance => _singleton;

  Future<UpcommigTaskListModel> getUpcommingTaskList() async {
    try {
      Response response = await getHttp(Endpoints.upcommigTask());

      if (response.statusCode == 200) {
        final data =
            UpcommigTaskListModel.fromRawJson(json.encode(response.data));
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
