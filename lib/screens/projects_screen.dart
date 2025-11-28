import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sida_internship_task/core/app_colors.dart';
import 'package:sida_internship_task/screens/search_screen.dart';

final projectFilterProvider = StateProvider<int>((ref) => 2);

class ProjectsScreen extends ConsumerWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(projectFilterProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Projects",
          style: TextStyle(
            color: AppColors.textBlack,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: AppColors.primaryBlue, size: 24.sp),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SearchScreen()));
            },
          ),
          SizedBox(width: 16.w),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 20.h),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 24.w),
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppColors.lightBlue.withOpacity(0.5),
              borderRadius: BorderRadius.circular(25.r),
            ),
            child: Row(
              children: [
                _buildTabItem(ref, 0, "To do", selectedFilter),
                _buildDivider(
                    visible: selectedFilter != 0 && selectedFilter != 1),
                _buildTabItem(ref, 1, "In progress", selectedFilter),
                _buildDivider(
                    visible: selectedFilter != 1 && selectedFilter != 2),
                _buildTabItem(ref, 2, "Finished", selectedFilter),
              ],
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 100.w,
                  width: 100.w,
                  decoration: BoxDecoration(
                    color: AppColors.lightBlue,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Icon(Icons.image_outlined,
                      size: 40.sp,
                      color: AppColors.primaryBlue.withOpacity(0.5)),
                ),
                SizedBox(height: 24.h),
                Text(
                  "Nothing here. For now.",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textBlack,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "This is where you'll find your\nfinished projects.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.textGrey,
                  ),
                ),
                SizedBox(height: 40.h),
                SizedBox(
                  height: 48.h,
                  width: 160.w,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      "Start a project",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider({required bool visible}) {
    return Container(
      width: 1.w,
      height: 16.h,
      color: visible ? AppColors.textGrey.withOpacity(0.3) : Colors.transparent,
    );
  }

  Widget _buildTabItem(
      WidgetRef ref, int index, String text, int selectedIndex) {
    final isSelected = index == selectedIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          ref.read(projectFilterProvider.notifier).state = index;
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(25.r),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2))
                  ]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: isSelected ? AppColors.textBlack : AppColors.textGrey,
            ),
          ),
        ),
      ),
    );
  }
}
