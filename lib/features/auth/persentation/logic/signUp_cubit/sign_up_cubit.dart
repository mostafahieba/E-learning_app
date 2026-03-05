import 'package:e_learning_app/features/auth/data/repo/auth_repo.dart';
import 'package:e_learning_app/features/auth/persentation/logic/signUp_cubit/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this.authRepo) : super(SignUpInitial());
  final AuthRepo authRepo;
  Future<void> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    if (!formKey.currentState!.validate()) return;

    emit(SignUpLoadingState());
    final result = await authRepo.signUp(
      email: email,
      name: name,
      password: password,
    );
    result.fold(
      (error) => emit(SignUpErrorState(error.toString())),
      (success) => emit(SignUpSuccessState()),
    );
  }

  var fullNameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  bool isPasswordVisible = true;

  void changePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(SignUpChangePasswordVisibilityState());
  }

  @override
  Future<void> close() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
