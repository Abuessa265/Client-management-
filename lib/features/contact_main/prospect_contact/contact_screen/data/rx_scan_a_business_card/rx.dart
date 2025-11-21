import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/business_card_model.dart';
import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';
import 'api.dart';

final class ScanABusinessCardRx extends RxResponseInt<BusinessCardModel> {
  final api = ScanABusinessCardApi.instance;

  ScanABusinessCardRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> scanABusinessCard({List<File>? imageList}) async {
    log(imageList.toString(), name: 'imageList');
    try {
      final data = await api.scanABusinessCard(
        imageList: imageList,
      );
      // ToastUtil.showShortToast('Scan a business card successfully');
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
        ToastUtil.showShortToast(
          message,
        );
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
