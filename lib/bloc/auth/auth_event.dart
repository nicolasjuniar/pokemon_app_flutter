import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginSubmitted extends AuthEvent {
  final String username;
  final String password;

  LoginSubmitted(this.username, this.password);
}

class RegisterSubmitted extends AuthEvent {
  final String username;
  final String password;

  RegisterSubmitted(this.username, this.password);
}
