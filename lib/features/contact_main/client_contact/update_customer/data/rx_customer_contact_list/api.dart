import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/update_customer/data/model/customer_contact_client_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class GetCustomerContactClientApi {
  static final GetCustomerContactClientApi _singleton =
      GetCustomerContactClientApi._internal();
  GetCustomerContactClientApi._internal();
  static GetCustomerContactClientApi get instance => _singleton;

  Future<CustomerContactClientModel> getAllCustomerClientList() async {
    try {
      Response response = await getHttp(Endpoints.customerClientList());

      if (response.statusCode == 200) {
        final data =
            CustomerContactClientModel.fromRawJson(json.encode(response.data));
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
