import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sida_internship_task/core/app_colors.dart';

final exploreCategoryProvider = StateProvider<int>((ref) => 1);

class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  final List<String> categories = const [
    "ALL EVENTS",
    "CONCERTS",
    "TECHNOLOGY",
    "SPORTS",
    "TOURS",
    "PLAYS"
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(exploreCategoryProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
                  children: [
                    Icon(Icons.search, size: 28.sp, color: AppColors.textBlack),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
                  children: List.generate(categories.length, (index) {
                    final isSelected = index == selectedCategory;
                    return GestureDetector(
                      onTap: () => ref
                          .read(exploreCategoryProvider.notifier)
                          .state = index,
                      child: Container(
                        margin: EdgeInsets.only(right: 12.w),
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 8.h),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryBlue
                              : AppColors.lightBlue,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? Colors.white
                                : AppColors.primaryBlue,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: 30.h),
              _buildSectionHeader("Near you", onSeeMore: () {}),
              SizedBox(height: 16.h),
              _buildHorizontalEventList(),
              SizedBox(height: 30.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  "Your events",
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textBlack),
                ),
              ),
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  children: [
                    _buildEventTile("Alicia Keys", "Olinda, Brazil"),
                    SizedBox(height: 12.h),
                    _buildEventTile("Michael Jackson", "Recife, Brazil"),
                  ],
                ),
              ),
              SizedBox(height: 30.h),
              _buildSectionHeader("Selling out", onSeeMore: () {}),
              SizedBox(height: 16.h),
              _buildHorizontalEventList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, {required VoidCallback onSeeMore}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textBlack)),
          GestureDetector(
            onTap: onSeeMore,
            child: Text("See more",
                style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBlue)),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalEventList() {
    final events = [
      {"artist": "Maroon 5", "loc": "Recife, Brazil", "date": "MAR 05"},
      {"artist": "Alicia Keys", "loc": "Olinda, Brazil", "date": "JUL 04"},
      {"artist": "Maroon 5", "loc": "Recife, Brazil", "date": "MAR 05"},
      {"artist": "Alicia Keys", "loc": "Olinda, Brazil", "date": "JUL 04"},
    ];

    return SizedBox(
      height: 260.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        scrollDirection: Axis.horizontal,
        itemCount: events.length,
        separatorBuilder: (_, __) => SizedBox(width: 16.w),
        itemBuilder: (context, index) {
          return _buildEventCard(
            events[index]["artist"]!,
            events[index]["loc"]!,
            events[index]["date"]!,
          );
        },
      ),
    );
  }

  Widget _buildEventCard(String artist, String location, String date) {
    return Container(
      width: 220.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    color: AppColors.lightBlue,
                    alignment: Alignment.center,
                    child: Icon(Icons.image_outlined,
                        size: 50.sp,
                        color: AppColors.primaryBlue.withOpacity(0.5)),
                  ),
                  Positioned(
                    top: 12.h,
                    right: 12.w,
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        date,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              color: const Color(0xFFF8FBFF),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(artist,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textBlack)),
                  SizedBox(height: 4.h),
                  Text(location,
                      style: TextStyle(
                          fontSize: 14.sp, color: AppColors.textGrey)),
                  SizedBox(height: 16.h),
                  SizedBox(
                    width: double.infinity,
                    height: 40.h,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFF8FBFF),
                        side: const BorderSide(color: AppColors.primaryBlue),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r)),
                      ),
                      child: Text(
                        "Buy tickets",
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlue),
                      ),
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

  Widget _buildEventTile(String artist, String location) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r),
        child: Row(
          children: [
            Container(
              width: 80.w,
              height: double.infinity,
              color: AppColors.lightBlue,
              child: Icon(
                Icons.image_outlined,
                color: AppColors.primaryBlue.withOpacity(0.5),
                size: 32.sp,
              ),
            ),
            Expanded(
              child: Container(
                height: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                color: const Color(0xFFF8FBFF),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(artist,
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textBlack)),
                        SizedBox(height: 4.h),
                        Text(location,
                            style: TextStyle(
                                fontSize: 14.sp, color: AppColors.textGrey)),
                      ],
                    ),
                    Icon(Icons.chevron_right, color: AppColors.textGrey),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
