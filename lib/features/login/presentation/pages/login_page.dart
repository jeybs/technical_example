import 'package:flutter/material.dart';
import 'package:technical_test/core/widgets/loading_dialog.dart';
import 'package:technical_test/core/widgets/message_dialog.dart';
import 'package:technical_test/core/widgets/primary_textfield.dart';
import 'package:technical_test/features/home/presentation/pages/home_page.dart';
import 'package:technical_test/features/login/presentation/blocs/login_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController usernameCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  late LoginBloc _loginBloc;

  @override
  void initState() {
    _loginBloc = LoginBloc();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<LoginBloc, LoginState>(
        bloc: _loginBloc,
        listener: (context, state) {
          if (state is Authenticating) {
            LoadingDialog.show(context);
          }

          if (state is AuthenticateFail) {
            LoadingDialog.hide(context);
            MessageDialog.show(context, title: "Oops!", message: state.message);
          }

          if (state is AuthenticateSuccess) {
            LoadingDialog.hide(context);

            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => HomePage()),
            );
          }
        },
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome!',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8.0),
              PrimaryTextfield(
                controller: usernameCtrl,
                onChange: (String value) {},
                label: "Username",
              ),
              const SizedBox(height: 8.0),
              PrimaryTextfield(
                controller: passwordCtrl,
                onChange: (String value) {},
                label: "Password",
                obscureText: true,
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300],
                  shadowColor: Colors.grey[300],
                  elevation: 0,
                  fixedSize: Size(MediaQuery.of(context).size.width, 50.0),
                  padding: const EdgeInsets.all(8.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
                onPressed: () async {
                  _loginBloc.add(
                    Login(
                      username: usernameCtrl.text,
                      password: passwordCtrl.text,
                    ),
                  );
                },
                child: Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
