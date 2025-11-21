import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/faq_list_model.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class GetFaqListApi {
  static final GetFaqListApi _singleton = GetFaqListApi._internal();
  GetFaqListApi._internal();
  static GetFaqListApi get instance => _singleton;

  Future<FaqListModel> userFaqList() async {
    try {
      Response response = await getHttp(Endpoints.userFaqList());

      if (response.statusCode == 200) {
        final data = FaqListModel.fromRawJson(json.encode(response.data));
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
