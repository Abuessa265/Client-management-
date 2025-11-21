// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/endpoints.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart';

final class UpdateProfileApi {
  static final UpdateProfileApi _singleton = UpdateProfileApi._internal();
  UpdateProfileApi._internal();
  static UpdateProfileApi get instance => _singleton;

  Future<Map> updateProfile({
    required String name,
    File? image,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "name": name,
      });

// // Add weekdays data properly
// for (int i = 0; i < weekdays.length; i++) {
//   data.fields.add(MapEntry('weekdays[$i][day]', weekdays[i]['day']));
//   data.fields.add(MapEntry('weekdays[$i][available_start_time]', weekdays[i]['available_start_time']));
//   data.fields.add(MapEntry('weekdays[$i][available_end_time]', weekdays[i]['available_end_time']));
//   data.fields.add(MapEntry('weekdays[$i][is_active]', weekdays[i]['is_active'].toString()));
// }

      if (image != null && await File(image.path).exists()) {
        data.files.add(
          MapEntry(
            'avatar',
            await MultipartFile.fromFile(image.path),
          ),
        );
      }

      Response response = await postHttp(Endpoints.updateProfile(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        log("Update profile successfully : $data");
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
