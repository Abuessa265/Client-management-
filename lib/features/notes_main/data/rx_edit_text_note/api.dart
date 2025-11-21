import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

// ignore: camel_case_types
final class textNoteEditMainApi {
  static final textNoteEditMainApi _singleton = textNoteEditMainApi._internal();
  textNoteEditMainApi._internal();
  static textNoteEditMainApi get instance => _singleton;

  Future<Map> textNoteEditMain({
    required String id,
    required String name,
    required String description,
    required String date,
  }) async {
    try {
      Map data = {
        'name': name,
        'description': description,
        'date': date,
      };

      Response response = await postHttp(Endpoints.userNotesTextEdit(id), data);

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
