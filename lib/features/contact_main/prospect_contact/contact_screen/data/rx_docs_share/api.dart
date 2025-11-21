import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/docs_share_model.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../../networks/dio/dio.dart';
import '/networks/endpoints.dart';

final class CustomerDocsShareApi {
  static final CustomerDocsShareApi _singleton =
      CustomerDocsShareApi._internal();
  CustomerDocsShareApi._internal();
  static CustomerDocsShareApi get instance => _singleton;

  Future<DocsShareModel> getCustomerDocsShare(
      int docsId, int customerId) async {
    try {
      Response response =
          await getHttp(Endpoints.docShareProspectClient(docsId, customerId));

      if (response.statusCode == 200) {
        final data = DocsShareModel.fromRawJson(json.encode(response.data));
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
