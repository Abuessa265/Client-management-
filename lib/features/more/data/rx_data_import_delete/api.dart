import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class DataImportDeleteApi {
  static final DataImportDeleteApi _singleton = DataImportDeleteApi._internal();
  DataImportDeleteApi._internal();
  static DataImportDeleteApi get instance => _singleton;

  Future<bool> dataImportDelete(String slug) async {
    try {
      Response response =
          await deleteHttp(Endpoints.dataExportDelete(slug: slug));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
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
