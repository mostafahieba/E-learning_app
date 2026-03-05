import 'package:e_learning_app/core/theme/app_colors.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/custom_elevated_button.dart';
import 'package:e_learning_app/features/course_details/data/details_repo.dart';
import 'package:e_learning_app/features/course_details/persentation/logic/details_cubit.dart';
import 'package:e_learning_app/features/course_details/persentation/logic/details_state.dart';
import 'package:e_learning_app/features/home/data/models/course_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key, required this.course});

  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DetailsCubit(DetailsRepo()),
      child: BlocConsumer<DetailsCubit, EnrollState>(
        listener: (context, state) {
          if (state is EnrollFailureState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }

          if (state is EnrollSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Enroll Success")),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.grey[200],
            appBar: AppBar(
              backgroundColor: AppColors.BlueColor,
              elevation: 0,
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              title: Text(
                "Course Details",
                style: GoogleFonts.publicSans(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// Card
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                course.image,
                                height: 180.h,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            SizedBox(height: 20.h),

                            /// Title
                            Text(
                              course.title,
                              style: GoogleFonts.nunitoSans(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            SizedBox(height: 8.h),

                            /// Price
                            Text(
                              "${course.price} EGP",
                              style: GoogleFonts.nunitoSans(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.green,
                              ),
                            ),

                            SizedBox(height: 24.h),

                            /// Description title
                            Text(
                              "Description",
                              style: GoogleFonts.publicSans(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            SizedBox(height: 8.h),
                            const Divider(),
                            SizedBox(height: 8.h),

                            /// Description text
                            Text(
                              course.desc,
                              style: GoogleFonts.publicSans(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: Colors.black54,
                                height: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),

                  /// Button / Loading
                  state is EnrollLoadingState
                      ? const CircularProgressIndicator()
                      : CustomElevatedButton(
                    text: "Start Course",
                    onPressed: () {
                      final userId = Supabase
                          .instance.client.auth.currentUser?.id;

                      if (userId != null) {
                        context
                            .read<DetailsCubit>()
                            .enrollCourse(course.id, userId);
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}