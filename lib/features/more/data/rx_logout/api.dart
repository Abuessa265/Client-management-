import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/constants/update_customer.dart';
import 'package:thibaudbdx_flutter/helpers/di.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class LogoutApi {
  static final LogoutApi _singleton = LogoutApi._internal();
  LogoutApi._internal();
  static LogoutApi get instance => _singleton;

  Future<bool> logout() async {
    try {
      String? token = appData.read(kKeyAccessToken);
      if (token == null) throw Exception('Token not found');

      DioSingleton.instance.update(token);

      Response response = await postHttp(Endpoints.logout(), {});

      if (response.statusCode == 200 || response.statusCode == 201) {
        // ToastUtil.showShortToast("Logout successful");

        // Clear session
        await appData.remove(kKeyAccessToken);
        await appData.remove(kKeyIsLoggedIn);

        return true;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      ToastUtil.showShortToast("Logout failed");
      rethrow;
    }
  }
}
