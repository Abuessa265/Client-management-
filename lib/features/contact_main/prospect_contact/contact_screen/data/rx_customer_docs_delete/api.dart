import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class CustomerDocsDeleteApi {
  static final CustomerDocsDeleteApi _singleton =
      CustomerDocsDeleteApi._internal();
  CustomerDocsDeleteApi._internal();
  static CustomerDocsDeleteApi get instance => _singleton;

  Future<bool> customerDocsDelete(int docId, int customerId) async {
    try {
      Response response =
          await deleteHttp(Endpoints.deleteCustomerDocs(docId, customerId));
      // // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        // final data = jsonDecode(jsonEncode(response.data));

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
