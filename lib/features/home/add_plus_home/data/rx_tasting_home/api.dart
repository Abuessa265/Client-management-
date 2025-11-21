import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class TastingCreateHomeApi {
  static final TastingCreateHomeApi _singleton =
      TastingCreateHomeApi._internal();
  TastingCreateHomeApi._internal();
  static TastingCreateHomeApi get instance => _singleton;

  Future<Map> tastingCreateHome({
    required String customer_id,
    required String name,
    required String description,
    required String date,
    required String time,
    required List<dynamic> ProductId,
  }) async {
    try {
      FormData data = FormData.fromMap({
        'customer_id': customer_id,
        'name': name,
        'description': description,
        'date': date,
        'time': time,
      });
      // Add productId data properly
      for (int i = 0; i < ProductId.length; i++) {
        data.fields.add(MapEntry('product_id[$i]', ProductId[i].toString()));
      }

      Response response = await postHttp(Endpoints.createTastingHome(), data);
      // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        final data = jsonDecode(jsonEncode(response.data));

        // ToastUtil.showShortToast("Create meeting successful");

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

final class MysingletonClass {
  // private constructor.
  MysingletonClass._internal();

  //only one object is created.
  static final MysingletonClass _singleton = MysingletonClass._internal();

  static MysingletonClass get instance => _singleton;
}
