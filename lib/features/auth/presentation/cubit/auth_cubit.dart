import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthState());

  void switchToSignUp() {
    emit(state.copyWith(screenMode: AuthScreenMode.signUp));
    clearErrors();
  }

  void switchToWelcome() {
    emit(state.copyWith(screenMode: AuthScreenMode.welcome));
    clearErrors();
  }

  void signUp(
    String email,
    String password,
  ) async {
    emit(state.copyWith(isLoading: true));
    await Future.delayed(const Duration(seconds: 2));
    emit(state.copyWith(isLoading: false));
    switchToWelcome();
  }

  void clearErrors() {
    emit(
      state.copyWith(
        emailError: () => null,
        passwordError: () => null,
        confirmPasswordError: () => null,
      ),
    );
  }

  String? validateEmail(String? email) {
    String? result;

    if (email == null || email.trim().isEmpty) {
      result = 'Email is required';
      emit(state.copyWith(emailError: () => result));
      return result;
    }
    final emailRegex = RegExp(r'^[\w\-.+]+@([\w-]+\.)+[\w-]{2,}$');
    if (!emailRegex.hasMatch(email.trim())) {
      result = 'Enter a valid email address';
      emit(state.copyWith(emailError: () => result));
      return result;
    }
    emit(state.copyWith(emailError: () => null));
    return null;
  }

  String? validatePassword(String? password) {
    String? result;

    if (password == null || password.isEmpty) {
      result = 'Password is required';
      emit(state.copyWith(passwordError: () => result));
      return result;
    }
    if (password.length < 8) {
      result = 'Password must be at least 8 characters';
      emit(state.copyWith(passwordError: () => result));
      return result;
    }
    emit(state.copyWith(passwordError: () => null));
    return null;
  }

  String? validateConfirmPassword(String? password, String? confirmPassword) {
    String? result;

    if (confirmPassword == null || confirmPassword.isEmpty) {
      result = 'Please confirm your password';
      emit(state.copyWith(confirmPasswordError: () => result));
      return result;
    }
    if (password != confirmPassword) {
      result = 'Passwords do not match';
      emit(state.copyWith(confirmPasswordError: () => result));
      return result;
    }
    emit(state.copyWith(confirmPasswordError: () => null));
    return null;
  }
}
