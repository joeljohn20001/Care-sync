// Events
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class AuthEvent {}
class LoginEvent extends AuthEvent {}
class RegisterEvent extends AuthEvent {}

// States
abstract class AuthState {}
class AuthInitial extends AuthState {}
class LoginState extends AuthState {}
class RegisterState extends AuthState {}

// Bloc
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial());

  @override
  Stream<AuthState> mapEventToState(AuthEvent event) async* {
    if (event is LoginEvent) {
      yield LoginState();
    } else if (event is RegisterEvent) {
      yield RegisterState();
    }
  }
}
