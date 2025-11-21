// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

// ignore: camel_case_types
final class mainTastingCreateApi {
  static final mainTastingCreateApi _singleton =
      mainTastingCreateApi._internal();
  mainTastingCreateApi._internal();
  static mainTastingCreateApi get instance => _singleton;

  Future<Map> mainTastingCreate({
    required String Name,
    required String Date,
    required String Time,
    required String Description,
    required List<dynamic> ProductId,
  }) async {
    try {
      FormData data = FormData.fromMap({
        'name': Name,
        'date': Date,
        'time': Time,
        'description': Description,
      });

      // Add productId data properly
      for (int i = 0; i < ProductId.length; i++) {
        data.fields.add(MapEntry('product_id[$i]', ProductId[i].toString()));
      }

      Response response = await postHttp(Endpoints.mainTestingCreate(), data);
      // // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        final data = jsonDecode(jsonEncode(response.data));

        //  ToastUtil.showShortToast("Update customer successful");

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
