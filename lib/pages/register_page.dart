import 'package:chat_app/features/blocs/auth_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import '../constants.dart';
import '../features/blocs/auth_bloc.dart';
import '../features/blocs/auth_state.dart';
import '../features/cubits/chat/chat_cubit.dart';
import '../helper/show_snack_bar.dart';
import '../widget/custom_button.dart';
import '../widget/custom_text_form_field.dart';
import 'chat_page.dart';

class RegisterPage extends StatelessWidget {
  static String id = 'RegisterPage';
  String? email, password;

  bool isLoading = false;

  GlobalKey<FormState> formKey = GlobalKey();

  RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is RegisterLoading) {
          isLoading = true;
        } else if (state is RegisterSuccess) {
          isLoading = false;
          BlocProvider.of<ChatCubit>(context).fetchMessages();
          Navigator.pushNamed(
            context,
            ChatPage.id,
            arguments: email,
          );
        } else if (state is RegisterFailure) {
          isLoading = false;
          showSnackBar(
            context,
            state.errMessage,
          );
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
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
                  children: [
                    const SizedBox(
                      height: 100.0,
                    ),
                    const Column(
                      children: [
                        Image(
                          image: AssetImage(
                            'assets/images/scholar.png',
                          ),
                        ),
                        // SizedBox(
                        //   height: 10.0,
                        // ),
                        Text(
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
                      'Register',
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
                          BlocProvider.of<AuthBloc>(context).add(RegisterEvent(
                              email: email!, password: password!));
                        }
                      },
                      buttonTitle: 'REGISTER',
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Already have an account',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.0,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'LOGIN',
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
        );
      },
    );
  }
}
