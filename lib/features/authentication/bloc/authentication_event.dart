import 'package:equatable/equatable.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthenticationEvent {
  final String email;
  final String password;

  const LoginRequested({required this.email, required this.password});
}

class LogoutRequested extends AuthenticationEvent {}


class RegisterRequested extends AuthenticationEvent {
  final String fullName;
  final String email;
  final String password;
  final String phoneNumber;
  final Object? address;

  const RegisterRequested({required this.fullName, required this.email, required this.password, required this.phoneNumber, this.address});
}

