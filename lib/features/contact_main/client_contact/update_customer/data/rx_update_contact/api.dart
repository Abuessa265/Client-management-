// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

// ignore: camel_case_types
final class customerUpdateApi {
  static final customerUpdateApi _singleton = customerUpdateApi._internal();
  customerUpdateApi._internal();
  static customerUpdateApi get instance => _singleton;

  Future<Map> customerUpdate({
    required int customerId,
    required String contact_type,
    required String company_name,
    required String owner_name,
    required String address,
    required String city,
    required String zip_code,
    required int phone,
    required String email,
    required String website,
    required String latitude,
    required String longitude,
    required String description,
    required List<int> tagsid,
  }) async {
    try {
      FormData data = FormData.fromMap({
        'contact_type': contact_type,
        'company_name': company_name,
        'owner_name': owner_name,
        'address': address,
        'city': city,
        'zip_code': zip_code,
        'phone': phone,
        'email': email,
        'website': website,
        'latitude': latitude,
        'longitude': longitude,
        'description': description,
      });

      // Add tagid data properly
      for (int i = 0; i < tagsid.length; i++) {
        data.fields.add(MapEntry('tag_id[$i]', tagsid[i].toString()));
      }

      Response response =
          await postHttp(Endpoints.customerUpdate(customerId), data);
      // // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        final data = jsonDecode(jsonEncode(response.data));

        //  ToastUtil.showShortToast("Update customer successful");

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

final class MysingletonClass {
  // private constructor.
  MysingletonClass._internal();

  //only one object is created.
  static final MysingletonClass _singleton = MysingletonClass._internal();

  static MysingletonClass get instance => _singleton;
}
