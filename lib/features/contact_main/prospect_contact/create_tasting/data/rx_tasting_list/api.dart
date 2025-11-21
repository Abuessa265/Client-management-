import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/model/prospect_tasting_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetProspectTastingApi {
  static final GetProspectTastingApi _singleton =
      GetProspectTastingApi._internal();
  GetProspectTastingApi._internal();
  static GetProspectTastingApi get instance => _singleton;

  Future<ProspectTastingListModel> getAllTastingList(int customerId) async {
    try {
      Response response =
          await getHttp(Endpoints.prospectTestingList(customerId));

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
