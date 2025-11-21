// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

// ignore: camel_case_types
final class taskEditClientApi {
  static final taskEditClientApi _singleton = taskEditClientApi._internal();
  taskEditClientApi._internal();
  static taskEditClientApi get instance => _singleton;

  Future<Map> taskEditClient({
    required String taskId,
    required String customer_id,
    required String name,
    required String description,
    required String date,
    required String time,
  }) async {
    try {
      Map data = {
        'customer_id': customer_id,
        'name': name,
        'description': description,
        'date': date,
        'time': time,
      };

      Response response = await postHttp(
          Endpoints.editTaskClient(taskId: taskId, customerId: customer_id),
          data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(jsonEncode(response.data));

        // ToastUtil.showShortToast("Create meeting successful");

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

final class MysingletonClass {
  // private constructor.
  MysingletonClass._internal();

  //only one object is created.
  static final MysingletonClass _singleton = MysingletonClass._internal();

  static MysingletonClass get instance => _singleton;
}
