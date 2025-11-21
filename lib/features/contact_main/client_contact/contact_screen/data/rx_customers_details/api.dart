import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/model/customer_contact_client_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class CustomerContactClientDetailsApi {
  static final CustomerContactClientDetailsApi _singleton =
      CustomerContactClientDetailsApi._internal();
  CustomerContactClientDetailsApi._internal();
  static CustomerContactClientDetailsApi get instance => _singleton;

  Future<CustomerContactClientDetailsModel> getAllCustomerClientDetails(
      int id) async {
    try {
      Response response = await getHttp(Endpoints.customerClientDetails(id));

      if (response.statusCode == 200) {
        final data = CustomerContactClientDetailsModel.fromRawJson(
            json.encode(response.data));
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
