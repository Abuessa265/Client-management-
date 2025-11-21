import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/tag_list_model.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class GetTagListApi {
  static final GetTagListApi _singleton = GetTagListApi._internal();
  GetTagListApi._internal();
  static GetTagListApi get instance => _singleton;

  Future<TagListModel> getAllTagList() async {
    try {
      Response response = await getHttp(Endpoints.tagList());

      if (response.statusCode == 200) {
        final data = TagListModel.fromRawJson(json.encode(response.data));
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
