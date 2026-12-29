import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:ims_task/networks/dio/dio.dart';
import 'package:ims_task/networks/endpoints.dart';
import 'package:ims_task/networks/exception_handler/data_source.dart';

final class ForgotEmailApi {
  static final ForgotEmailApi _singleton = ForgotEmailApi._internal();
  ForgotEmailApi._internal();
  static ForgotEmailApi get instance => _singleton;

  Future<Map> forgotEmailApi({required String email}) async {
    try {
      FormData data = FormData.fromMap({"email": email});

      Response response = await postHttp(Endpoints.forgotEmail(), data);

      if (response.statusCode == 201) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
