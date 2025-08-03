import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthEvent>((event, emit) async {
      if (event is LoginEvent) {
        emit(LoginLoading());
        try {
          UserCredential user = await FirebaseAuth.instance
              .signInWithEmailAndPassword(
                  email: event.email, password: event.password);
          emit(LoginSuccess());
        } on FirebaseAuthException catch (ex) {
          if (ex.code == 'user-not-found') {
            emit(LoginFailure(errMessage: 'No user found for that email.'));
          } else if (ex.code == 'wrong-password') {
            emit(LoginFailure(
                errMessage: 'Wrong password provided for that user.'));
          } else {
            emit(LoginFailure(
                errMessage: ex.message ?? 'An unknown error occurred.'));
          }
        }
      } else if (event is RegisterEvent) {
        emit(RegisterLoading());
        try {
          UserCredential user = await FirebaseAuth.instance
              .createUserWithEmailAndPassword(
                  email: event.email, password: event.password);

          // If registration is successful
          emit(RegisterSuccess());
        } on FirebaseException catch (ex) {
          // If registration fails, emit RegisterFailure with the error message
          if (ex.code == 'email-already-in-use') {
            emit(RegisterFailure(errMessage: 'The email is already in use.'));
          } else if (ex.code == 'weak-password') {
            emit(RegisterFailure(errMessage: 'The password is too weak.'));
          } else {
            emit(RegisterFailure(
                errMessage: ex.message ?? 'An unknown error occurred.'));
          }
        } catch (e) {
          // Handle any other exceptions
          emit(RegisterFailure(errMessage: e.toString()));
        }
      }
    });
  }
}
