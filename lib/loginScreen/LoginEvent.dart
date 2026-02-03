// Events
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/database/DataManager.dart';

abstract class LoginEvent {}

class SubmitLoginEvent extends LoginEvent {
  final String email;
  final String password;

  SubmitLoginEvent(this.email, this.password);
}

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {}

class LoginFailure extends LoginState {
  final String error;

  LoginFailure(this.error);
}

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<SubmitLoginEvent>((event, emit) async {
      await Future.delayed(const Duration(seconds: 2));
      int status = await DataManager().loginUser(event.email, event.password);
      if (status == 1) {
        emit(LoginSuccess());
      } else {
        emit(LoginFailure("Invalid email or password."));
      }
    });
  }
}
