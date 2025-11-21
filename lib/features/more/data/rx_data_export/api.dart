// ignore_for_file: non_constant_identifier_names

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/data_export_model.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class DataExportApi {
  static final DataExportApi _singleton = DataExportApi._internal();
  DataExportApi._internal();
  static DataExportApi get instance => _singleton;

  Future<DataExportModel> getDataExport(String slug) async {
    try {
      Response response = await getHttp(Endpoints.dataExport(slug: slug));

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Data = DataExportModel.fromJson(response.data);
        return Data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}

final class MysingletonClass {
  // private constructor.
  MysingletonClass._internal();

  //only one object is created.
  static final MysingletonClass _singleton = MysingletonClass._internal();

  static MysingletonClass get instance => _singleton;
}
