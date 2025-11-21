// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/endpoints.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart';

final class AddProductApi {
  static final AddProductApi _singleton = AddProductApi._internal();
  AddProductApi._internal();
  static AddProductApi get instance => _singleton;

  Future<Map> addprodct({
    required String wine_name,
    required String cuvee,
    required String type,
    required String color,
    required String soil_type,
    required String harvest_ageing,
    required String food,
    required String tasting_notes,
    required String awards,
    required String company_name,
    required String address,
    required String phone,
    required String email,
    required String website,
    File? image,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "wine_name": wine_name,
        "cuvee": cuvee,
        "type": type,
        "color": color,
        "soil_type": soil_type,
        "harvest_ageing": harvest_ageing,
        "food": food,
        "tasting_notes": tasting_notes,
        "awards": awards,
        "company_name": company_name,
        "address": address,
        "phone": phone,
        "email": email,
        "website": website,
      });

// // Add weekdays data properly
// for (int i = 0; i < weekdays.length; i++) {
//   data.fields.add(MapEntry('weekdays[$i][day]', weekdays[i]['day']));
//   data.fields.add(MapEntry('weekdays[$i][available_start_time]', weekdays[i]['available_start_time']));
//   data.fields.add(MapEntry('weekdays[$i][available_end_time]', weekdays[i]['available_end_time']));
//   data.fields.add(MapEntry('weekdays[$i][is_active]', weekdays[i]['is_active'].toString()));
// }

      if (image != null && await File(image.path).exists()) {
        data.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(image.path),
          ),
        );
      }

      Response response = await postHttp(Endpoints.creatproduct(), data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        log("Product successfully with data: $data");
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
