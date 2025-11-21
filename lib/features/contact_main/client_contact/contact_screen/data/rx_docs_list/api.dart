import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/customer_docs_list_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class ClientDocsListApi {
  static final ClientDocsListApi _singleton = ClientDocsListApi._internal();
  ClientDocsListApi._internal();
  static ClientDocsListApi get instance => _singleton;

  Future<CustomerDocsListModel> getClientDocsList(int customerId) async {
    try {
      Response response = await getHttp(Endpoints.clientDocsList(customerId));

      if (response.statusCode == 200) {
        final data =
            CustomerDocsListModel.fromRawJson(json.encode(response.data));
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
