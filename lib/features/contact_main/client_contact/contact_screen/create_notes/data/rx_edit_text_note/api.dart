// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

// ignore: camel_case_types
final class textNoteClientEditApi {
  static final textNoteClientEditApi _singleton =
      textNoteClientEditApi._internal();
  textNoteClientEditApi._internal();
  static textNoteClientEditApi get instance => _singleton;

  Future<Map> textNoteClientEdit({
    required String textId,
    required String customer_id,
    required String name,
    required String description,
    required String date,
  }) async {
    try {
      Map data = {
        'customer_id': customer_id,
        'name': name,
        'description': description,
        'date': date,
      };

      Response response = await postHttp(
          Endpoints.editTextNoteClient(textId: textId, customerId: customer_id),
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
