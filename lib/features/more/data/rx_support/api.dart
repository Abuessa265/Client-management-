import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class SupportApi {
  static final SupportApi _singleton = SupportApi._internal();
  SupportApi._internal();
  static SupportApi get instance => _singleton;

  Future<Map> support({
    required String name,
    required String email,
    required String content,
  }) async {
    try {
      final data = {
        "name": name,
        "email": email,
        "content": content,
      };

      Response response = await postHttp(Endpoints.support(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(jsonEncode(response.data));

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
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
