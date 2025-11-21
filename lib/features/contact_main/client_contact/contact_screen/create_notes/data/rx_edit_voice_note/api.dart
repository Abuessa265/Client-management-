// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class VoiceNoteEditClientApi {
  static final VoiceNoteEditClientApi _singleton =
      VoiceNoteEditClientApi._internal();
  VoiceNoteEditClientApi._internal();
  static VoiceNoteEditClientApi get instance => _singleton;

  Future<Map> voiceNoteEditClient({
    required String voiceId,
    required String customer_id,
    required String title,
    required String description,
    required String date,
  }) async {
    try {
      Map data = {
        'customer_id': customer_id,
        'title': title,
        'description': description,
        'date': date,
      };

      Response response = await postHttp(
          Endpoints.editVoiceNoteClient(
            voiceId: voiceId,
          ),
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
