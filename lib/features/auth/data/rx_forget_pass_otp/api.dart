import 'dart:convert';
import 'package:dio/dio.dart';
 import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

// ignore: camel_case_types
final class forgetPassOtpApi {
  static final forgetPassOtpApi _singleton = forgetPassOtpApi._internal();
  forgetPassOtpApi._internal();
  static forgetPassOtpApi get instance => _singleton;

  Future<Map> forgetpassotp({
    // required String email,
    required String email,
    required String otp,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "email": email,
        "otp": otp,
      });

      Response response = await postHttp(Endpoints.forgetPassVerifyOtp(), data);
      // // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        final data = jsonDecode(jsonEncode(response.data));

        // ToastUtil.showShortToast("Forget pass Otp Successful");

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
