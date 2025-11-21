// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/endpoints.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';

final class AddBusinessCardApi {
  static final AddBusinessCardApi _singleton = AddBusinessCardApi._internal();
  AddBusinessCardApi._internal();
  static AddBusinessCardApi get instance => _singleton;

  Future<Map> addBusinessCard({
    File? imageFont,
    File? imageBack,
  }) async {
    try {
      FormData data = FormData.fromMap({});

      if (imageFont != null && await File(imageFont.path).exists()) {
        data.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(imageFont.path),
          ),
        );
      }

      Response response = await postHttp(Endpoints.scanBusinessCard(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        log("Scan business card successfully with data: $data");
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
