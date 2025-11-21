// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/home/model/profile_data_model.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class GetProfileDataApi {
  static final GetProfileDataApi _singleton = GetProfileDataApi._internal();
  GetProfileDataApi._internal();
  static GetProfileDataApi get instance => _singleton;

  Future<ProfileDataModel> getProfileData() async {
    try {
      Response response = await getHttp(Endpoints.updateProfileData());

      if (response.statusCode == 200) {
        final data = ProfileDataModel.fromRawJson(json.encode(response.data));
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
