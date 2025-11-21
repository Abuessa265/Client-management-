// ignore_for_file: use_build_context_synchronously
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/data/rx_docs_share/api.dart';
import 'package:thibaudbdx_flutter/features/contact_main/prospect_contact/contact_screen/model/docs_share_model.dart';

import 'package:thibaudbdx_flutter/helpers/toast.dart';
import 'package:thibaudbdx_flutter/networks/rx_base.dart';

final class GetCustomerDocsShareRX extends RxResponseInt<DocsShareModel> {
  final api = CustomerDocsShareApi.instance;

  GetCustomerDocsShareRX({required super.empty, required super.dataFetcher});

  ValueStream get allCustomerDocsListStream => dataFetcher.stream;

  Future<DocsShareModel> getAllCustomerDocsShare(
      int docsId, int customerId) async {
    try {
      DocsShareModel data = await api.getCustomerDocsShare(docsId, customerId);
      handleSuccessWithReturn(data);
      // ToastUtil.showShortToast('Document shared successfully');
      return data;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["error"]);
      } else if (error.response!.statusCode == 401) {
        // NavigationService.popAndReplace(Routes.newScreen);
      } else {
        ToastUtil.showShortToast(error.response!.data["error"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return false;
  }
}
