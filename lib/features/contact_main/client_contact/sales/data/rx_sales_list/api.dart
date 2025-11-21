import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/sales/model/customer_sales_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class ClientSalesListApi {
  static final ClientSalesListApi _singleton = ClientSalesListApi._internal();
  ClientSalesListApi._internal();
  static ClientSalesListApi get instance => _singleton;

  Future<CustomerSalesListModel> getClientSalesList(int customerId) async {
    try {
      Response response = await getHttp(Endpoints.clientSalesList(customerId));

      if (response.statusCode == 200) {
        final data =
            CustomerSalesListModel.fromRawJson(json.encode(response.data));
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
