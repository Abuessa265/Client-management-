import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/home/model/upcomming_tasting_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class UpcommingTastingListApi {
  static final UpcommingTastingListApi _singleton =
      UpcommingTastingListApi._internal();
  UpcommingTastingListApi._internal();

  static UpcommingTastingListApi get instance => _singleton;

  Future<UpcommigTastingListModel> getUpcommingTastingList() async {
    try {
      Response response = await getHttp(Endpoints.upcommigTasting());

      if (response.statusCode == 200) {
        final data =
            UpcommigTastingListModel.fromRawJson(json.encode(response.data));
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
