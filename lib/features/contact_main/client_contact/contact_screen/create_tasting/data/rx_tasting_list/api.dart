import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/model/prospect_tasting_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetClientTastingApi {
  static final GetClientTastingApi _singleton = GetClientTastingApi._internal();
  GetClientTastingApi._internal();
  static GetClientTastingApi get instance => _singleton;

  Future<ProspectTastingListModel> getAllClientTastingList(
      int customerId) async {
    try {
      Response response =
          await getHttp(Endpoints.clientTestingList(customerId));

      if (response.statusCode == 200) {
        final data =
            ProspectTastingListModel.fromRawJson(json.encode(response.data));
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
