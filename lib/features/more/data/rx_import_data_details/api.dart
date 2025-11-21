import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_import_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetImportDataDetailsApi {
  static final GetImportDataDetailsApi _singleton =
      GetImportDataDetailsApi._internal();
  GetImportDataDetailsApi._internal();
  static GetImportDataDetailsApi get instance => _singleton;

  Future<DataImportDetailsModel> getDataImportDetails(
    String slug,
  ) async {
    try {
      Response response =
          await getHttp(Endpoints.importDataDetails(slug: slug));

      if (response.statusCode == 200) {
        final data =
            DataImportDetailsModel.fromRawJson(json.encode(response.data));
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
