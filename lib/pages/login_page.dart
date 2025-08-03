import 'package:chat_app/features/blocs/auth_bloc.dart';
import 'package:chat_app/features/blocs/auth_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../constants.dart';
import '../features/blocs/auth_state.dart';
import '../features/cubits/chat/chat_cubit.dart';
import '../helper/show_snack_bar.dart';
import '../widget/custom_button.dart';
import '../widget/custom_text_form_field.dart';
import 'chat_page.dart';
import 'register_page.dart';

class LoginPage extends StatelessWidget {
  static const String id = 'LoginPage';
  String? email, password;

  GlobalKey<FormState> formKey = GlobalKey();

  bool isLoading = false;

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LoginLoading) {
          isLoading = true;
        } else if (state is LoginSuccess) {
          isLoading = false;
          BlocProvider.of<ChatCubit>(context).fetchMessages();
          Navigator.pushNamed(
            context,
            ChatPage.id,
            arguments: email,
          );
        } else if (state is LoginFailure) {
          isLoading = false;
          showSnackBar(
            context,
            state.errMessage,
          );
        }
      },
      builder: (context, state) => ModalProgressHUD(
        inAsyncCall: isLoading,
        child: Scaffold(
          backgroundColor: kPrimaryColor,
          body: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8.0,
            ),
            child: Form(
              key: formKey,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  const SizedBox(
                    height: 100.0,
                  ),
                  Column(
                    children: [
                      Image.asset(
                        'assets/images/scholar.png',
                      ),
                      // SizedBox(
                      //   height: 10.0,
                      // ),
                      const Text(
                        'Scholar Chat',
                        style: TextStyle(
                          fontSize: 24.0,
                          fontFamily: 'Pacifico',
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 75.0,
                  ),
                  const Text(
                    'LOGIN',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  CustomTextFormField(
                    onChanged: (data) {
                      email = data;
                    },
                    hintText: 'Email',
                  ),
                  const SizedBox(
                    height: 10.0,
                  ),
                  CustomTextFormField(
                    onChanged: (data) {
                      password = data;
                    },
                    hintText: 'Password',
                    obscureText: true,
                  ),
                  const SizedBox(
                    height: 20.0,
                  ),
                  CustomButton(
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        BlocProvider.of<AuthBloc>(context).add(
                            LoginEvent(email: email!, password: password!));
                      }
                    },
                    buttonTitle: 'LOGIN',
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Don\'t have an account?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.0,
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, RegisterPage.id),
                        child: const Text(
                          'Register',
                          style: TextStyle(
                            color: Color(0xffc7ede6),
                            fontSize: 16.0,
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
