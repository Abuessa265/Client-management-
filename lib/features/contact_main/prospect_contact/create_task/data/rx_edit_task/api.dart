import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

// ignore: camel_case_types
final class taskEditApi {
  static final taskEditApi _singleton = taskEditApi._internal();
  taskEditApi._internal();
  static taskEditApi get instance => _singleton;

  Future<Map> taskEdit({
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
          Endpoints.editTaskProspect(taskId: taskId, customerId: customer_id),
          data);
      // // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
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
