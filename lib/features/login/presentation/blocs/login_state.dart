part of 'login_bloc.dart';

@immutable
sealed class LoginState {
  const LoginState();
}

final class LoginInitial extends LoginState {}

class Authenticating extends LoginState {
  const Authenticating();
}

class AuthenticateSuccess extends LoginState {}

class AuthenticateFail extends LoginState {
  final String message;

  const AuthenticateFail({required this.message});
}
