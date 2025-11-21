import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/all_map_show_model.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class GetAllMapShowApi {
  static final GetAllMapShowApi _singleton = GetAllMapShowApi._internal();
  GetAllMapShowApi._internal();
  static GetAllMapShowApi get instance => _singleton;

  Future<AllMapShowModel> getAllMap() async {
    try {
      Response response = await getHttp(Endpoints.allMapShow());

      if (response.statusCode == 200) {
        final data = AllMapShowModel.fromRawJson(json.encode(response.data));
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
