import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class ProductDeleteApi {
  static final ProductDeleteApi _singleton = ProductDeleteApi._internal();
  ProductDeleteApi._internal();
  static ProductDeleteApi get instance => _singleton;

  Future<Map> deleteProduct(int id) async {
    try {
      final data = {
        "id": id,
      };

      Response response = await deleteHttp(Endpoints.deletproduct(id), data);
      // // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        // final data = jsonDecode(jsonEncode(response.data));

        // ToastUtil.showShortToast("Delete successful");
        final Data = response.data;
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
