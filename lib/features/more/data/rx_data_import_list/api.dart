import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_import_list_model.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class GetDataImportListApi {
  static final GetDataImportListApi _singleton =
      GetDataImportListApi._internal();
  GetDataImportListApi._internal();
  static GetDataImportListApi get instance => _singleton;

  Future<DataImportListModel> getDataImportList() async {
    try {
      Response response = await getHttp(Endpoints.dataImportList());

      if (response.statusCode == 200) {
        final data =
            DataImportListModel.fromRawJson(json.encode(response.data));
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
