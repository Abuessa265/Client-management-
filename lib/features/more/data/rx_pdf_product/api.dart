import 'package:dio/dio.dart';
import 'package:thibaudbdx_flutter/features/more/model/product_pdf_model.dart';
 import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class ProductPDFApi {
  static final ProductPDFApi _singleton = ProductPDFApi._internal();
  ProductPDFApi._internal();
  static ProductPDFApi get instance => _singleton;

  Future<PdfGenerationResponseModel> getproductpdf(int id) async {
    try {
  
      Response response = await getHttp(Endpoints.generateproductpdf(id));
      // // authorization header is set before making the api call
      // DioSingleton.instance.update(appData.read(kKeyAccessToken));

      if (response.statusCode == 200 || response.statusCode == 201) {
        // final data = jsonDecode(response.data);
        // final data = jsonDecode(jsonEncode(response.data));

        // ToastUtil.showShortToast("PDF Generated successful");
        PdfGenerationResponseModel Data = PdfGenerationResponseModel.fromJson(response.data);
        return Data;
        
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
