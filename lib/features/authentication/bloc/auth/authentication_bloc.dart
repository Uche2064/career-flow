import 'package:career_flow/features/authentication/bloc/auth/authentication_event.dart';
import 'package:career_flow/features/authentication/bloc/auth/authentication_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc() : super(AuthenticationInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<RegisterRequested>(_onRegisterRequested);
  }

  void _onLoginRequested(
    LoginRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoading());
    try {} catch (e) {
      emit(AuthenticationFailure(message: e.toString()));
    }
  }

  void _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthenticationState> emit,
  ) {
    emit(Unauthenticated());
  }

  void _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthenticationState> emit,
  ) {
    emit(AuthenticationLoading());
    try {} catch (e) {
      emit(AuthenticationFailure(message: e.toString()));
    }
  }
}
