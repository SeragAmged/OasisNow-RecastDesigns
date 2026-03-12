import 'package:equatable/equatable.dart';

enum AuthScreenMode { welcome, signUp }

class AuthState extends Equatable {
  final AuthScreenMode screenMode;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;
  final bool isLoading;
  const AuthState({
    this.screenMode = AuthScreenMode.welcome,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,
    this.isLoading = false,
  });

  @override
  List<Object?> get props => [
    screenMode,
    emailError,
    passwordError,
    confirmPasswordError,
    isLoading,
  ];
  AuthState copyWith({
    AuthScreenMode? screenMode,
    String? Function()? emailError,
    String? Function()? passwordError,
    String? Function()? confirmPasswordError,
    bool? isLoading,
  }) {
    return AuthState(
      screenMode: screenMode ?? this.screenMode,
      isLoading: isLoading ?? this.isLoading,
      emailError: emailError != null ? emailError() : this.emailError,
      passwordError: passwordError != null
          ? passwordError()
          : this.passwordError,
      confirmPasswordError: confirmPasswordError != null
          ? confirmPasswordError()
          : this.confirmPasswordError,
    );
  }
}
