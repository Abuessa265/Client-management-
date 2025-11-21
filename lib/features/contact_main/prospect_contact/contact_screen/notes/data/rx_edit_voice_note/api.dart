import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

// ignore: camel_case_types
final class voiceNoteEditApi {
  static final voiceNoteEditApi _singleton = voiceNoteEditApi._internal();
  voiceNoteEditApi._internal();
  static voiceNoteEditApi get instance => _singleton;

  Future<Map> voiceNoteEdit({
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
          Endpoints.editVoiceNoteProspect(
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
