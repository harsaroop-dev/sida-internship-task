import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sida_internship_task/core/app_colors.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final List<Map<String, dynamic>> _products = [
    {"name": "Amazing Shoes", "price": "€ 12.00"},
    {"name": "Fabulous Shoes", "price": "€ 15.00"},
    {"name": "Fantastic Shoes", "price": "€ 15.00"},
    {"name": "Spectacular Shoes", "price": "€ 12.00"},
    {"name": "Stunning Shoes", "price": "€ 12.00"},
    {"name": "Wonderful Shoes", "price": "€ 15.00"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(height: 10.h),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F9),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    prefixIcon:
                        const Icon(Icons.search, color: AppColors.textBlack),
                    hintText: "Shoes",
                    hintStyle:
                        TextStyle(color: AppColors.textBlack, fontSize: 16.sp),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildOutlinedButton(
                    child: Row(
                      children: [
                        Icon(Icons.swap_vert,
                            size: 18.sp, color: AppColors.textGrey),
                        SizedBox(width: 8.w),
                        Text("Sort",
                            style: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.textGrey,
                                fontWeight: FontWeight.w500)),
                        SizedBox(width: 8.w),
                        Icon(Icons.keyboard_arrow_down,
                            size: 18.sp, color: AppColors.textGrey),
                      ],
                    ),
                    onTap: () {},
                  ),
                  _buildOutlinedButton(
                    child: Row(
                      children: [
                        Icon(Icons.tune,
                            size: 18.sp, color: AppColors.textGrey),
                        SizedBox(width: 8.w),
                        Text("Filter",
                            style: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.textGrey,
                                fontWeight: FontWeight.w500)),
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.all(5.w),
                          decoration: const BoxDecoration(
                            color: AppColors.primaryBlue,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            "2",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    onTap: () {},
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: GridView.builder(
                  itemCount: _products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h,
                    childAspectRatio: 0.82,
                  ),
                  itemBuilder: (context, index) {
                    final item = _products[index];
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              color: AppColors.lightBlue,
                              child: Icon(Icons.image_outlined,
                                  color: AppColors.primaryBlue.withOpacity(0.5),
                                  size: 50.sp),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(12.w),
                            color: const Color(0xFFF8FBFF),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item["name"],
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textBlack,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  item["price"],
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textBlack,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOutlinedButton(
      {required Widget child, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.borderGrey),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: child,
      ),
    );
  }
}
