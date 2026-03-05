import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:e_learning_app/features/auth/persentation/logic/signUp_cubit/sign_up_cubit.dart';
import 'package:e_learning_app/features/auth/persentation/logic/signUp_cubit/sign_up_state.dart';
import 'package:e_learning_app/features/auth/persentation/screens/login_screen.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/custom_elevated_button.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/custom_text.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/custom_text_buttom.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/custom_text_form_field.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/top_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(AuthRepo()),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: BlocConsumer<SignUpCubit, SignUpState>(
            listener: (context, state) {
              if (state is SignUpSuccessState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Account Created Successfully")),
                );

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                );
              }

              if (state is SignUpErrorState) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              final cubit = context.read<SignUpCubit>();

              return Form(
                key: cubit.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TopLogo(text: 'Sign Up'),
                    SizedBox(height: 24.h),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 40,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// FULL NAME
                          CustomText(text: 'Full Name'),
                          SizedBox(height: 5.h),
                          CustomTextFormField(
                            controller: cubit.fullNameController,
                            obscureText: false,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter your Full Name';
                              }
                              return null;
                            },
                            hintText: 'Enter your full name',
                            prefixIcon: Icons.person_outline,
                            suffixIcon: null,
                          ),

                          SizedBox(height: 20),

                          /// EMAIL
                          CustomText(text: 'Email'),
                          SizedBox(height: 5.h),
                          CustomTextFormField(
                            controller: cubit.emailController,
                            obscureText: false,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Please enter your Email';
                              }
                              return null;
                            },
                            hintText: 'Enter your email',
                            prefixIcon: Icons.email_outlined,
                            suffixIcon: null,
                          ),

                          SizedBox(height: 20),

                          /// PASSWORD
                          CustomText(text: 'Password'),
                          SizedBox(height: 5.h),

                          BlocBuilder<SignUpCubit, SignUpState>(
                            builder: (context, state) {
                              return CustomTextFormField(
                                controller: cubit.passwordController,
                                obscureText: cubit.isPasswordVisible,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter your password';
                                  }
                                  return null;
                                },
                                hintText: 'Enter your password',
                                prefixIcon: Icons.lock_outlined,
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    cubit.changePasswordVisibility();
                                  },
                                  icon: Icon(
                                    cubit.isPasswordVisible
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                  ),
                                ),
                              );
                            },
                          ),

                          SizedBox(height: 20.h),

                          /// BUTTON
                          state is SignUpLoadingState
                              ? const Center(child: CircularProgressIndicator())
                              : CustomElevatedButton(
                                  text: 'Sign Up',
                                  onPressed: () {
                                    cubit.signUp(
                                      name: cubit.fullNameController.text
                                          .trim(),
                                      email: cubit.emailController.text.trim(),
                                      password: cubit.passwordController.text
                                          .trim(),
                                    );
                                  },
                                ),

                          SizedBox(height: 30.h),

                          CustomTextButtom(
                            text1: 'Already have an account?',
                            text2: 'Login',
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LoginScreen(),
                                ),
                              );
                            },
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
      ),
    );
  }
}
