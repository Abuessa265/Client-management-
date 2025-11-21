import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/testing_main/model/main_tasting_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetMainTastingApi {
  static final GetMainTastingApi _singleton = GetMainTastingApi._internal();
  GetMainTastingApi._internal();
  static GetMainTastingApi get instance => _singleton;

  Future<MainTastingListModel> getAllMainTastingList() async {
    try {
      Response response = await getHttp(Endpoints.mainTestingList());

      if (response.statusCode == 200) {
        final data =
            MainTastingListModel.fromRawJson(json.encode(response.data));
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
