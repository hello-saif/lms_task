import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/helpers/rx_error.dart';
import 'package:ims_task/networks/api_acess.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await dashboardRXObj.dashboardRX();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: StreamBuilder<Object?>(
          stream: dashboardRXObj.dataFetcher.stream,
          builder: (context, snapshot) {
            if (snapshot.hasError) return _errorView(snapshot.error);

            // Model ba Map, duitar sathei kaj korbe.
            final json = snapshot.hasData
                ? jsonDecode(jsonEncode(snapshot.data))
                : null;
            final data = json?['data'];
            if (data == null) {
              return const Center(child: CircularProgressIndicator());
            }
            return _content(data);
          },
        ),
      ),
    );
  }

  Widget _errorView(Object? error) {
    final forbidden =
        error is DioException && error.response?.statusCode == 403;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              forbidden ? Icons.school : Icons.wifi_off,
              size: 64.r,
              color: AppColors.warmAccent,
            ),
            SizedBox(height: 16.h),
            Text(
              forbidden
                  ? 'Dashboard is only for instructors and admins.\n'
                        'Explore the Courses tab to start learning.'
                  : errorMessage(error),
              textAlign: TextAlign.center,
              style: TextFontStyle.authSubtitle,
            ),
            if (!forbidden)
              TextButton(
                onPressed: _load,
                child: Text('Retry'.tr, style: TextFontStyle.authLink),
              ),
          ],
        ),
      ),
    );
  }

  Widget _content(Map<String, dynamic> data) {
    final totals = data['totals'] ?? {};
    final List daily = data['daily'] ?? [];
    final List top = data['topCourses'] ?? [];

    final stats = [
      ('Courses', '${totals['courses'] ?? 0}', Icons.menu_book),
      ('Published', '${totals['publishedCourses'] ?? 0}', Icons.public),
      ('Students', '${totals['students'] ?? 0}', Icons.people),
      ('Enrollments', '${totals['enrollments'] ?? 0}', Icons.how_to_reg),
      ('Completion', '${totals['completionPercent'] ?? 0}%', Icons.task_alt),
      ('Revenue', '${totals['revenue'] ?? 0}', Icons.payments),
      ('Avg Rating', '${totals['averageRating'] ?? '-'}', Icons.star),
      ('To Grade', '${totals['submissionsToGrade'] ?? 0}', Icons.grading),
    ];

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(20.r),
        children: [
          Text('Dashboard'.tr, style: TextFontStyle.authTitle),
          SizedBox(height: 16.h),
          LayoutBuilder(
            builder: (context, box) => Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: [
                for (final (label, value, icon) in stats)
                  SizedBox(
                    width: (box.maxWidth - 12.w) / 2,
                    child: _card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(icon, color: AppColors.primaryColor),
                          SizedBox(height: 8.h),
                          Text(value, style: _bold(22)),
                          Text(label, style: TextFontStyle.authHint),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'Enrollments (last ${daily.length} days)',
            style: TextFontStyle.authLabel,
          ),
          SizedBox(height: 12.h),
          _chart(daily),
          SizedBox(height: 24.h),
          Text('Top Courses'.tr, style: TextFontStyle.authLabel),
          SizedBox(height: 12.h),
          for (final course in top) ...[
            _topCourse(course),
            SizedBox(height: 12.h),
          ],
        ],
      ),
    );
  }

  Widget _chart(List daily) {
    num max = 1;
    for (final d in daily) {
      final num n = d['enrollments'] ?? 0;
      if (n > max) max = n;
    }

    return _card(
      child: Column(
        children: [
          SizedBox(
            height: 120.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final d in daily)
                  Expanded(
                    child: Tooltip(
                      message: '${d['date']}: ${d['enrollments']}',
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 1),
                        height: 2 + 118.h * (d['enrollments'] ?? 0) / max,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (daily.isNotEmpty) ...[
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${daily.first['date']}', style: TextFontStyle.authHint),
                Text('${daily.last['date']}', style: TextFontStyle.authHint),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _topCourse(dynamic course) {
    final num percent = course['completionPercent'] ?? 0;

    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('${course['title'] ?? ''}', style: _bold(15)),
          SizedBox(height: 4.h),
          Text(
            '${course['students'] ?? 0} students  •  '
            'Revenue ${course['revenue'] ?? 0}  •  '
            '★ ${course['ratingAverage'] ?? '-'}',
            style: TextFontStyle.authHint,
          ),
          SizedBox(height: 10.h),
          LinearProgressIndicator(
            value: percent / 100,
            minHeight: 6.h,
            color: AppColors.warmAccent,
            backgroundColor: AppColors.warmAccentLight,
          ),
          SizedBox(height: 4.h),
          Text('$percent% completed', style: TextFontStyle.authHint),
        ],
      ),
    );
  }

  TextStyle _bold(double size) => TextFontStyle.authInput.copyWith(
    fontSize: size.sp,
    fontWeight: FontWeight.w700,
  );

  Widget _card({required Widget child}) => Container(
    padding: EdgeInsets.all(14.r),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14.r),
    ),
    child: child,
  );
}
