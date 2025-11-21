// ignore_for_file: non_constant_identifier_names, camel_case_types, depend_on_referenced_packages

import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';
import 'package:http_parser/http_parser.dart';

final class importDataFileApi {
  static final importDataFileApi _singleton = importDataFileApi._internal();
  importDataFileApi._internal();
  static importDataFileApi get instance => _singleton;

  Future<Map> importData({
    required File? csvFile,
  }) async {
    try {
      // FormData data = FormData.fromMap({'csv_file': csvFile});
      FormData data = FormData.fromMap({
        'csv_file': await MultipartFile.fromFile(
          csvFile!.path,
          filename: csvFile.path.split('/').last,
          contentType: MediaType('text', 'csv'),
        ),
      });

      Response response = await postHttp(Endpoints.importData(), data);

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
