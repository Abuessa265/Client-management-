import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/customer_contact_details_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class CustomerContactDetailsApi {
  static final CustomerContactDetailsApi _singleton =
      CustomerContactDetailsApi._internal();
  CustomerContactDetailsApi._internal();
  static CustomerContactDetailsApi get instance => _singleton;

  Future<CustomerContactDetailsModel> getAllCustomerDetails(int id) async {
    try {
      Response response = await getHttp(Endpoints.customerDetails(id));

      if (response.statusCode == 200) {
        final data =
            CustomerContactDetailsModel.fromRawJson(json.encode(response.data));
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
