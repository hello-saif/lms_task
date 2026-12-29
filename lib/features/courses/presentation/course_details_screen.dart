import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/features/courses/model/courses_details_response_mdoel.dart';
import 'package:ims_task/features/courses/model/courses_list_response_model.dart';
import 'package:ims_task/features/courses/presentation/widgets/course_widgets.dart';
import 'package:ims_task/helpers/ui_helpers.dart';
import 'package:ims_task/networks/api_acess.dart';

class CourseDetailsScreen extends StatefulWidget {
  /// Data from the list, shown while the details load.
  final Datum course;

  const CourseDetailsScreen({super.key, required this.course});

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final id = widget.course.id;
    if (id == null) return;
    await coursesDetailsRXObj.coursesDetailsRX(id: id);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<CoursesDetailsResponseModel>(
      stream: coursesDetailsRXObj.dataFetcher.stream,
      builder: (context, snapshot) {
        final course = widget.course;
        // The stream may still hold the previously opened course.
        final response = snapshot.data?.data;
        final d = response?.id == course.id ? response : null;

        final String title = d?.title ?? course.title ?? '';
        final String instructor =
            d?.instructorName ?? course.instructorName ?? '';
        final String description = d?.description ?? course.description ?? '';
        final String? category = d?.category ?? course.category;
        final String? level = d?.level ?? course.level;
        final int lessons = d?.lessonCount ?? course.lessonCount ?? 0;
        final int students = d?.studentCount ?? course.studentCount ?? 0;
        final num? rating = d?.ratingAverage ?? course.ratingAverage;
        final int ratingCount = d?.ratingCount ?? course.ratingCount ?? 0;


        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            title: Text('Course Details'.tr, style: TextFontStyle.authLabel),
          ),
          body: RefreshIndicator(
            onRefresh: _load,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(20.r),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: CourseThumbnail(
                    path: d?.thumbnailUrl ?? course.thumbnailUrl,
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                Text(title, style: TextFontStyle.authTitle),
                UIHelper.verticalSpace(8.h),
                Text(instructor, style: TextFontStyle.authSubtitle),
                UIHelper.verticalSpace(16.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    for (final text in [
                      if (category != null) category,
                      if (level != null) level,
                      '$lessons lessons',
                      '$students students',
                      rating == null
                          ? 'No ratings yet'
                          : '★ ${rating.toStringAsFixed(1)} ($ratingCount)',
                    ])
                      Chip(
                        backgroundColor: AppColors.primaryLight,
                        label: Text(text, style: TextFontStyle.authInput),
                      ),
                  ],
                ),
                UIHelper.verticalSpace(20.h),
                Text('About this course'.tr, style: TextFontStyle.authLabel),
                UIHelper.verticalSpace(8.h),
                Text(description, style: TextFontStyle.authSubtitle),
              ],
            ),
          ),
        
        );
      },
    );
  }
}
