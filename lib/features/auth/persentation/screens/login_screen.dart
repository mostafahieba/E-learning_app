import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:e_learning_app/features/auth/persentation/logic/login_cubit/login_cubit.dart';
import 'package:e_learning_app/features/auth/persentation/logic/login_cubit/login_state.dart';
import 'package:e_learning_app/features/auth/persentation/screens/signUp_screen.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/custom_elevated_button.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/custom_text.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/custom_text_buttom.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/custom_text_form_field.dart';
import 'package:e_learning_app/features/auth/persentation/screens/widgets/top_logo.dart';
import 'package:e_learning_app/features/layout/screens/layout_bottom_nav_bar_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(AuthRepo()),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              if (state is LoginSuccessState) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Login Success")));

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LayoutBottomNavBarScreen()),
                );
              }

              if (state is LoginErrorState) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.error)));
              }
            },
            builder: (context, state) {
              final cubit = context.read<LoginCubit>();

              return Form(
                key: cubit.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TopLogo(text: 'Login'),
                    SizedBox(height: 24.h),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 40,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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

                          BlocBuilder<LoginCubit, LoginState>(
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

                          SizedBox(height: 15.h),

                          /// LOGIN BUTTON
                          state is LoginLoadingState
                              ? const Center(child: CircularProgressIndicator())
                              : CustomElevatedButton(
                                  text: 'Login',
                                  onPressed: () {
                                    cubit.signIn(
                                      email: cubit.emailController.text.trim(),
                                      password: cubit.passwordController.text
                                          .trim(),
                                    );
                                  },
                                ),

                          SizedBox(height: 30.h),

                          CustomTextButtom(
                            text1: 'Don\'t have an account?',
                            text2: 'Sign Up',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignUpScreen(),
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
