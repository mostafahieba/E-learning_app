import 'package:e_learning_app/core/routing/routes.dart';
import 'package:e_learning_app/features/course_details/persentation/screens/course_details_screen.dart';
import 'package:e_learning_app/features/home/data/repo/home_repo.dart';
import 'package:e_learning_app/features/home/persentation/logic/home_cubit.dart';
import 'package:e_learning_app/features/home/persentation/logic/home_state.dart';
import 'package:e_learning_app/features/home/persentation/widgets/custom_Container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(HomeRepo())..getCourses(),
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            backgroundColor: const Color(0xFFF5F5FA),
            body: Column(
              children: [
                const CustomContainer(),
                SizedBox(height: 10.h),

                /// 🟡 Loading
                if (state is LoadingHomeState)
                  const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  )
                /// 🔴 Error
                else if (state is ErrorHomeState)
                  Expanded(
                    child: Center(
                      child: Text(
                        state.errorMsg,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  )
                /// 🟢 Success
                else if (state is SuccessHomeState)
                  state.courses.isEmpty
                      ? const Expanded(
                          child: Center(child: Text("No Courses Found")),
                        )
                      : Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: GridView.builder(
                              shrinkWrap: true,
                              itemCount: state.courses.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 10,
                                    mainAxisSpacing: 10,
                                    childAspectRatio: 4 / 5,
                                  ),
                              itemBuilder: (context, index) {
                                final course = state.courses[index];

                                return Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(.05),
                                        blurRadius: 10,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            child: Image.network(
                                              course.image,
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              errorBuilder:
                                                  (
                                                    context,
                                                    error,
                                                    stackTrace,
                                                  ) => Icon(Icons.image),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 8.h),
                                        Text(
                                          course.title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.nunitoSans(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(height: 4.h),
                                        Text(
                                          "${course.price} EGP",
                                          style: GoogleFonts.nunitoSans(
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF4B5563),
                                          ),
                                        ),
                                        SizedBox(height: 8.h),
                                        SizedBox(
                                          width: double.infinity,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:  Color(
                                                0xFF3B71D8,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                            ),
                                            onPressed: () {
                                              Navigator.pushNamed(context, AppRoutes.courseDetailsScreen,
                                                arguments: course
                                              );
                                            },
                                            child: Text(
                                              'Show Details',
                                              style: GoogleFonts.nunitoSans(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        )
                else
                  const SizedBox(),
              ],
            ),
          );
        },
      ),
    );
  }
}
