import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:ims_task/features/courses/model/courses_details_response_mdoel.dart';
import '../../../../../../../../networks/dio/dio.dart';
import '../../../../../../../../networks/endpoints.dart';
import '../../../../../../../../networks/exception_handler/data_source.dart';

final class CoursesDetailsApi {
  static final CoursesDetailsApi _singleton = CoursesDetailsApi._internal();
  CoursesDetailsApi._internal();
  static CoursesDetailsApi get instance => _singleton;

  Future<CoursesDetailsResponseModel> coursesDetailsApi({required String id}) async {
    try {
      Response response = await getHttp(Endpoints.coursesDetails(id));
      if (response.statusCode == 200) {
        // final data = json.decode(json.encode(response.data));
        final data = CoursesDetailsResponseModel.fromRawJson(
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
