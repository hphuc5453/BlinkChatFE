part of 'login_bloc.dart';

enum LoginStatus { none }

class LoginState extends Equatable {
  const LoginState({
    this.baseStatus = BaseStatus.initial,
    this.loginStatus = LoginStatus.none,
    this.email = '',
    this.password = '',
    this.errorMessage,
  });

  final LoginStatus loginStatus;
  final BaseStatus baseStatus;
  final String email;
  final String password;
  final String? errorMessage;

  LoginState copyWith({
    LoginStatus? loginStatus,
    BaseStatus? baseStatus,
    String? username,
    String? password,
    String? errorMessage,
  }) {
    return LoginState(
      loginStatus: loginStatus ?? this.loginStatus,
      baseStatus: baseStatus ?? this.baseStatus,
      email: username ?? this.email,
      password: password ?? this.password,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [loginStatus, email, errorMessage, baseStatus, password];
}
