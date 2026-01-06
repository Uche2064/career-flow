abstract class AuthViewEvent {}

class SwitchToLoginEvent extends AuthViewEvent {}

class SwitchToRegisterEvent extends AuthViewEvent {}

class SwitchToForgotPasswordEvent extends AuthViewEvent {}

class SwitchToVerifyCodeEvent extends AuthViewEvent {}