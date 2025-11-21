import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/create_tasting/model/prospect_tasting_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetClientTastingDetailsApi {
  static final GetClientTastingDetailsApi _singleton =
      GetClientTastingDetailsApi._internal();
  GetClientTastingDetailsApi._internal();
  static GetClientTastingDetailsApi get instance => _singleton;

  Future<ProspectTastingDetailsModel> getClientTastingDetailsList(
      int productId, int customerId) async {
    try {
      Response response =
          await getHttp(Endpoints.clientTestingDetails(productId, customerId));

      if (response.statusCode == 200) {
        final data =
            ProspectTastingDetailsModel.fromRawJson(json.encode(response.data));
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
