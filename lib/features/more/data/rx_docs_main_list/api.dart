import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/main_docs_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class MainDocsListApi {
  static final MainDocsListApi _singleton = MainDocsListApi._internal();
  MainDocsListApi._internal();
  static MainDocsListApi get instance => _singleton;

  Future<MainDocsListModel> getMainDocsList() async {
    try {
      Response response = await getHttp(Endpoints.userDocsList());

      if (response.statusCode == 200) {
        final data = MainDocsListModel.fromRawJson(json.encode(response.data));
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
