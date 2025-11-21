import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

// ignore: camel_case_types
final class meetingEditApi {
  static final meetingEditApi _singleton = meetingEditApi._internal();
  meetingEditApi._internal();
  static meetingEditApi get instance => _singleton;

  Future<Map> meetingEdit({
    required String meetingId,
    required String customer_id,
    required String name,
    required String description,
    required String location,
    required String date,
    required String time,
    required bool reminder,
    // ignore: non_constant_identifier_names
    required int reminder_time, //int
  }) async {
    try {
      Map data = {
        'customer_id': customer_id,
        'name': name,
        'description': description,
        'location': location,
        'date': date,
        'time': time,
        'reminder': reminder,
        'reminder_time': reminder_time,
      };

      Response response = await postHttp(
          Endpoints.editMeetingProspect(
              meetingId: meetingId, customerId: customer_id),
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
