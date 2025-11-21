// ignore_for_file: non_constant_identifier_names

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/model/sales_sxport_model.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class DataExportSelesApi {
  static final DataExportSelesApi _singleton = DataExportSelesApi._internal();
  DataExportSelesApi._internal();
  static DataExportSelesApi get instance => _singleton;

  Future<SalesExportModel> selesDataExport(int customer_id) async {
    try {
      Response response = await getHttp(Endpoints.salesExport(customer_id));

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Data = SalesExportModel.fromJson(response.data);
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
