import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'login_event.dart';

part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<Login>(_login);
  }

  Future<void> _login(Login event, Emitter<LoginState> emit) async {
    emit(const Authenticating());

    /// Check if username and password has value
    if (event.username.isEmpty || event.password.isEmpty) {
      emit(
        AuthenticateFail(message: "Kindly enter your username and password"),
      );

      return;
    }

    return emit(AuthenticateSuccess());
  }
}
