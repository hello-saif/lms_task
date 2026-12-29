import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/features/courses/model/courses_list_response_model.dart';
import 'package:ims_task/features/courses/presentation/course_details_screen.dart';
import 'package:ims_task/features/courses/presentation/widgets/course_widgets.dart';
import 'package:ims_task/helpers/ui_helpers.dart';
import 'package:ims_task/networks/api_acess.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  @override
  void initState() {
    super.initState();
    coursesListRXObj.coursesListRX();
  }

  @override
  void dispose() {
    coursesListRXObj.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(20.r),
            child: Text('Courses'.tr, style: TextFontStyle.authTitle),
          ),
          Expanded(
            child: StreamBuilder<CoursesLsitResponseModel>(
              stream: coursesListRXObj.dataFetcher,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Error Loading data'));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final courses = snapshot.data!.data ?? [];
                final hasNext = snapshot.data!.meta?.hasNext == true;

                return RefreshIndicator(
                  onRefresh: coursesListRXObj.coursesListRX,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    itemCount: courses.isEmpty
                        ? 1
                        : courses.length + (hasNext ? 1 : 0),
                    itemBuilder: (context, i) {
                      if (courses.isEmpty) {
                        return Center(
                          child: Text(
                            'No courses found'.tr,
                            style: TextFontStyle.authSubtitle,
                          ),
                        );
                      }
                      if (i == courses.length) {
                        return TextButton(
                          onPressed: coursesListRXObj.loadMore,
                          child: Text(
                            'Load more'.tr,
                            style: TextFontStyle.authLink,
                          ),
                        );
                      }
                      return _CourseCard(course: courses[i]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  final Datum course;

  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.only(bottom: 16.h),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => CourseDetailsScreen(course: course),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CourseThumbnail(path: course.thumbnailUrl),
            Padding(
              padding: EdgeInsets.all(14.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextFontStyle.authInput.copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    course.instructorName ?? '',
                    style: TextFontStyle.authHint,
                  ),
                  UIHelper.verticalSpace(8.h),
                  Text(
                    '${course.lessonCount ?? 0} lessons  •  '
                    '★ ${(course.ratingAverage ?? 0).toStringAsFixed(1)}  •  '
                    '${(course.price ?? 0) == 0 ? 'Free' : course.price}',
                    style: TextFontStyle.authInput.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
