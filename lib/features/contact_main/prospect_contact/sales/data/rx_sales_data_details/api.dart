import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_import_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetImportDataSalseDetailsApi {
  static final GetImportDataSalseDetailsApi _singleton =
      GetImportDataSalseDetailsApi._internal();
  GetImportDataSalseDetailsApi._internal();
  static GetImportDataSalseDetailsApi get instance => _singleton;

  Future<DataImportDetailsModel> getDataImportDetailsSales(
    int customerId,
  ) async {
    try {
      Response response =
          await getHttp(Endpoints.salesDetailsProspect(customerId));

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
