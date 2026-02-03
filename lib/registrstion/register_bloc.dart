// Events
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled/database/DataManager.dart';

abstract class RegisterEvent {}

class SubmitRegisterEvent extends RegisterEvent {
  final String username;
  final String email;
  final String password;
  final String confirmPassword;

  SubmitRegisterEvent(
      this.username, this.email, this.password, this.confirmPassword);
}

// States
abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {}

class RegisterFailure extends RegisterState {
  final String error;

  RegisterFailure(this.error);
}

// Bloc
class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(RegisterInitial()) {
    on<SubmitRegisterEvent>((event, emit) async {
      emit(RegisterLoading());
      await Future.delayed(const Duration(seconds: 1));
      if (event.password != event.confirmPassword) {
        emit(RegisterFailure("Passwords do not match."));
      } else if (event.username.isEmpty ||
          event.email.isEmpty ||
          event.password.isEmpty) {
        emit(RegisterFailure("All fields are required."));
      } else {
        DataManager().registerUser(event.username, event.password, event.email);
        emit(RegisterSuccess());
      }
    });
  }
}
