import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/inactive/model/inactive_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class InactiveListApi {
  static final InactiveListApi _singleton = InactiveListApi._internal();
  InactiveListApi._internal();
  static InactiveListApi get instance => _singleton;

  Future<InactiveModel> getInactive() async {
    try {
      Response response = await getHttp(Endpoints.inactiveList());

      if (response.statusCode == 200) {
        final data = InactiveModel.fromRawJson(json.encode(response.data));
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
