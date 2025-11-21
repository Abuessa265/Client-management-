// // ignore_for_file: non_constant_identifier_names, camel_case_types

// import 'dart:convert';
// import 'package:dio/dio.dart';
// import 'package:thibaudbdx_flutter/networks/dio/dio.dart';
// import 'package:thibaudbdx_flutter/networks/exception_handler/data_source.dart';
// import '/networks/endpoints.dart';

// final class prospectContactAddApi {
//   static final prospectContactAddApi _singleton =
//       prospectContactAddApi._internal();
//   prospectContactAddApi._internal();
//   static prospectContactAddApi get instance => _singleton;

//   Future<Map> contactAdd({
//     required String ownerName,
//     required String Phone,
//   }) async {
//     try {
//       FormData data =
//           FormData.fromMap({'owner_name': ownerName, 'phone': Phone});

//       Response response = await postHttp(Endpoints.importContact(), data);

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         // final data = jsonDecode(response.data);
//         final data = jsonDecode(
//           jsonEncode(response.data),
//         );
//         return data;
//       } else {
//         throw DataSource.DEFAULT.getFailure();
//       }
//     } catch (error) {
//       // Handle generic errors
//       rethrow;
//     }
//   }
// }

// final class MysingletonClass {
//   // private constructor.
//   MysingletonClass._internal();

//   //only one object is created.
//   static final MysingletonClass _singleton = MysingletonClass._internal();

//   static MysingletonClass get instance => _singleton;
// }
