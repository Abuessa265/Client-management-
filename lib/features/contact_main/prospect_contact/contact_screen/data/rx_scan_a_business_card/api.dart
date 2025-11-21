// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/business_card_model.dart';

import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/endpoints.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';

final class ScanABusinessCardApi {
  static final ScanABusinessCardApi _singleton =
      ScanABusinessCardApi._internal();
  ScanABusinessCardApi._internal();
  static ScanABusinessCardApi get instance => _singleton;

  Future<BusinessCardModel> scanABusinessCard({List<File>? imageList}) async {
    try {
      FormData data = FormData();

      if (imageList != null && imageList.isNotEmpty) {
        // send as an array with key "images"
        data.files.addAll(
          imageList.map(
            (file) => MapEntry(
              'images[]', // API expects "images" array
              MultipartFile.fromFileSync(
                file.path,
                filename: file.path.split('/').last,
              ),
            ),
          ),
        );
      }

      Response response = await postHttp(
        Endpoints.scanABusinessCard(),
        data,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = BusinessCardModel.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      log(error.toString(), name: 'erroressa');
      rethrow;
    }
  }
}
