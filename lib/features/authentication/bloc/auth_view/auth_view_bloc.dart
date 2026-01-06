import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_event.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthViewBloc extends Bloc<AuthViewEvent, AuthViewState> {
  AuthViewBloc() : super(AuthViewState.login) {
    on<SwitchToLoginEvent>(_onSwitchToLoginEvent);
    on<SwitchToRegisterEvent>(_onSwitchToRegisterEvent);
    on<SwitchToForgotPasswordEvent>(_onSwitchToForgotPasswordEvent);
    on<SwitchToVerifyCodeEvent>(_onSwitchToVerifyCodeEvent);
  }

  void _onSwitchToVerifyCodeEvent(
    SwitchToVerifyCodeEvent event,
    Emitter<AuthViewState> emit,
  ) {
    emit(AuthViewState.verifyCode);
  }

  void _onSwitchToLoginEvent(
    SwitchToLoginEvent event,
    Emitter<AuthViewState> emit,
  ) {
    emit(AuthViewState.login);
  }

  void _onSwitchToRegisterEvent(
    SwitchToRegisterEvent event,
    Emitter<AuthViewState> emit,
  ) {
    emit(AuthViewState.register);
  }

  void _onSwitchToForgotPasswordEvent(
    SwitchToForgotPasswordEvent event,
    Emitter<AuthViewState> emit,
  ) {
    emit(AuthViewState.forgotPassword);
  }
}