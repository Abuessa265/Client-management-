import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/customer_activity_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class CustomerActivityApi {
  static final CustomerActivityApi _singleton = CustomerActivityApi._internal();
  CustomerActivityApi._internal();
  static CustomerActivityApi get instance => _singleton;

  Future<CustomerActivityModel> getCustomerActivity(int customerId) async {
    try {
      Response response = await getHttp(Endpoints.customerActivity(customerId));

      if (response.statusCode == 200) {
        final data =
            CustomerActivityModel.fromRawJson(json.encode(response.data));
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
