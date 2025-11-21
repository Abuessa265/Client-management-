import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/support_list_model.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class GetSupportListApi {
  static final GetSupportListApi _singleton = GetSupportListApi._internal();
  GetSupportListApi._internal();
  static GetSupportListApi get instance => _singleton;

  Future<SupportListModel> userSupportList() async {
    try {
      Response response = await getHttp(Endpoints.userSupportList());

      if (response.statusCode == 200) {
        final data = SupportListModel.fromRawJson(json.encode(response.data));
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
