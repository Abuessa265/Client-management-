import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class UpdateTagApi {
  static final UpdateTagApi _singleton = UpdateTagApi._internal();
  UpdateTagApi._internal();
  static UpdateTagApi get instance => _singleton;

  Future<Map> updateTag({
    required int id,
    required String name,
    required String color,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "name": name,
        "color": color,
      });

      Response response = await postHttp(
          Endpoints.tagUpdate(
            id,
          ),
          data);
      // // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        final data = jsonDecode(jsonEncode(response.data));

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
