// ignore_for_file: use_build_context_synchronously, non_constant_identifier_names

 import 'dart:io';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';
import 'api.dart';

final class AddBusinessRx extends RxResponseInt<Map> {
  final api = AddBusinessCardApi.instance;

  AddBusinessRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> addprodct({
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
    File? imageFont,
  }) async {
    try {
      Map data = await api.addBusinessCard(
        imageFont: imageFont,
      );
      // log("Product successfully with data: $data");
      // ToastUtil.showShortToast('Product created');
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      ToastUtil.showShortToast('Error occured');
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException && error.response != null) {
      final message = error.response!.data["message"];
      if (message is String) {
        ToastUtil.showShortToast(message);
        return false;
      }

      if (message is Map) {
        final errorMessage =
            message.values.whereType<List>().map((e) => e.first).join("\n");
        ToastUtil.showShortToast(errorMessage);
        return false;
      }
    }

    final defaultMessage = "Something went wrong";
    ToastUtil.showShortToast(defaultMessage);
    return false;
  }
}
