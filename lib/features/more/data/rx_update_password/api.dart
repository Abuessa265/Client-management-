import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class UserUpdatePasswordApi {
  static final UserUpdatePasswordApi _singleton =
      UserUpdatePasswordApi._internal();
  UserUpdatePasswordApi._internal();
  static UserUpdatePasswordApi get instance => _singleton;

  Future<Map> updatepassword({
    required String oldPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "old_password": oldPassword,
        "password": newPassword,
        "password_confirmation": confirmNewPassword,
      });

      Response response = await postHttp(Endpoints.userUpdatePassword(), data);
      // // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        final data = jsonDecode(jsonEncode(response.data));

        log('jahid data: ${data.runtimeType}');
        ToastUtil.showShortToast("Update password successful.");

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
