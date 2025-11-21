import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/testing_main/model/main_tasting_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetMainTastingDetailsApi {
  static final GetMainTastingDetailsApi _singleton =
      GetMainTastingDetailsApi._internal();
  GetMainTastingDetailsApi._internal();
  static GetMainTastingDetailsApi get instance => _singleton;

  Future<MainTastingDetailsModel> getAllTastingDetailsMain(
      int tastingId) async {
    try {
      Response response = await getHttp(Endpoints.mainTestingDetails(
        tastingId,
      ));

      if (response.statusCode == 200) {
        final data =
            MainTastingDetailsModel.fromRawJson(json.encode(response.data));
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
