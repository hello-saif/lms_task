import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:ims_task/features/profile/model/profile_response_model.dart';
import '../../../../../../../networks/dio/dio.dart';
import '../../../../../../../networks/endpoints.dart';
import '../../../../../../../networks/exception_handler/data_source.dart';

final class ProfileApi {
  static final ProfileApi _singleton = ProfileApi._internal();
  ProfileApi._internal();
  static ProfileApi get instance => _singleton;

  Future<ProfileResponseModel> profileApi() async {
    try {
      Response response = await getHttp(Endpoints.profile());
      if (response.statusCode == 200) {
        // final data = json.decode(json.encode(response.data));
        final data = ProfileResponseModel.fromRawJson(
          json.encode(response.data),
        );
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
