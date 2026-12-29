// import 'package:adethpatterson/feature/auth/sign_in/model/login_response_model.dart';
// import 'package:adethpatterson/networks/dio/dio.dart';
// import 'package:adethpatterson/networks/endpoints.dart';
// import 'package:adethpatterson/networks/exception_handler/data_source.dart';
import 'package:dio/dio.dart';
import 'package:ims_task/features/auth/model/login_response_model.dart';
import 'package:ims_task/networks/dio/dio.dart';
import 'package:ims_task/networks/endpoints.dart';
import 'package:ims_task/networks/exception_handler/data_source.dart';

final class LoginApi {
  static final LoginApi _singleton = LoginApi._internal();
  LoginApi._internal();
  static LoginApi get instance => _singleton;

  Future<LoginResponseModel> loginApi({
    required String email,
    required String password,
    required String deviceName,
  }) async {
    try {
      Map data = {
        "email": email,
        "password": password,
        "deviceName": deviceName,
      };

      Response response = await postHttp(Endpoints.login(), data);

      if (response.statusCode == 200) {
        final data = LoginResponseModel.fromJson((response.data));

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      // throw ErrorHandler.handle(error).failure.responseMessage;
      rethrow;
    }
  }
}
