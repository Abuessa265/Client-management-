// ignore_for_file: non_constant_identifier_names, camel_case_types

import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class docsCreateApi {
  static final docsCreateApi _singleton = docsCreateApi._internal();
  docsCreateApi._internal();
  static docsCreateApi get instance => _singleton;

  Future<Map> docCreate({
    required String customer_id,
    required List<File>? file,
  }) async {
    try {
      FormData data = FormData.fromMap({
        'customer_id': customer_id,
      });
      // // Add weekdays data properly
      // Add files to FormData
      if (file != null && file.isNotEmpty) {
        for (int i = 0; i < file.length; i++) {
          data.files.add(MapEntry(
            'file[$i]',
            await MultipartFile.fromFile(
              file[i].path,
              filename: file[i].path.split('/').last,
            ),
          ));
        }
      }

      Response response = await postHttp(Endpoints.docsCreate(), data);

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
