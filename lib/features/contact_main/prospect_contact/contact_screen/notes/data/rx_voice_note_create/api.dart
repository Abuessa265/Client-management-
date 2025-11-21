// ignore_for_file: non_constant_identifier_names, camel_case_types, depend_on_referenced_packages

import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';
import 'package:http_parser/http_parser.dart';

final class voiceNoteCreateApi {
  static final voiceNoteCreateApi _singleton = voiceNoteCreateApi._internal();
  voiceNoteCreateApi._internal();
  static voiceNoteCreateApi get instance => _singleton;

  Future<Map> voiceNoteCreate({
    required String Customer_id,
    required String Title,
    required File? Voice_file,
    required String Description,
    required int Duration,
    required String Date,
  }) async {
    try {
      FormData data = FormData.fromMap({
        'customer_id': Customer_id,
        'title': Title,
        'voice_file': await MultipartFile.fromFile(Voice_file!.path,
            filename: Voice_file.path.split('/').last,
            contentType: MediaType('audio', 'acc')),
        'description': Description,
        'duration': Duration,
        'date': Date,
      });

      Response response = await postHttp(Endpoints.voiceNoteCreate(), data);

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
