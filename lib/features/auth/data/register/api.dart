import 'package:dio/dio.dart';
import 'package:ims_task/features/auth/model/register_response_model.dart';
import 'package:ims_task/networks/dio/dio.dart';
import 'package:ims_task/networks/endpoints.dart';
import 'package:ims_task/networks/exception_handler/data_source.dart';

final class RegisterApi {
  static final RegisterApi _singleton = RegisterApi._internal();
  RegisterApi._internal();
  static RegisterApi get instance => _singleton;

  Future<RegisterResponseModel> registerApi({
    required String name,
    required String email,
    required String password,
    required String deviceName,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "name": name,
        "email": email,
        "password": password,
        "deviceName": deviceName,
      });

      Response response = await postHttp(Endpoints.register(), data);

      if (response.statusCode == 201) {
        final data = RegisterResponseModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
