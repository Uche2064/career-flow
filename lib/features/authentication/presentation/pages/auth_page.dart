import 'package:career_flow/cors/constants/image_string.dart';
import 'package:career_flow/cors/theme/theme_cubit.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_bloc.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_event.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_state.dart';
import 'package:career_flow/features/authentication/presentation/widgets/auth_switcher.dart';
import 'package:career_flow/features/authentication/presentation/widgets/forgot_password_widget.dart';
import 'package:career_flow/features/authentication/presentation/widgets/login_form_widget.dart';
import 'package:career_flow/features/authentication/presentation/widgets/register_form_widget.dart';
import 'package:career_flow/features/authentication/presentation/widgets/reset_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:iconsax/iconsax.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authViewBloc = context.watch<AuthViewBloc>();
    final themeBloc = context.watch<ThemeCubit>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Gap(60),
                // App Logo
                Align(
                  alignment: Alignment.topRight,
                  child: Image.asset(
                    ImageString.appLogo,
                    height: 80,
                    width: 80,
                  ),
                ),
                Gap(40),
                // App Name
                authViewBloc.state != AuthViewState.forgotPassword
                    ? Text(
                        "Career Flow",
                        style: theme.textTheme.headlineLarge?.copyWith(
                          fontSize: 32,
                        ),
                      )
                    : Row(
                        children: [
                          IconButton(
                            icon: Icon(Iconsax.arrow_left_1, size: 32),
                            onPressed: () {
                              authViewBloc.add(SwitchToLoginEvent());
                            },
                          ),
                          Text(
                            "Forgot Password",
                            style: theme.textTheme.titleMedium,
                          ),
                        ],
                      ),
                Gap(20),

                // login or register switcher
                BlocBuilder<AuthViewBloc, AuthViewState>(
                  builder: (context, state) {
                    return state != AuthViewState.forgotPassword &&
                            state != AuthViewState.verifyCode
                        ? Column(
                            children: [
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                height: 50,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: theme.colorScheme.surface,
                                  border: Border.all(
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.05),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    AuthSwitcher(
                                      theme: theme,
                                      text: "Login",
                                      onTap: () {
                                        authViewBloc.add(SwitchToLoginEvent());
                                      },
                                      isActive:
                                          authViewBloc.state ==
                                          AuthViewState.login,
                                    ),
                                    AuthSwitcher(
                                      theme: theme,
                                      text: "Register",
                                      onTap: () {
                                        authViewBloc.add(
                                          SwitchToRegisterEvent(),
                                        );
                                      },
                                      isActive:
                                          authViewBloc.state ==
                                          AuthViewState.register,
                                    ),
                                  ],
                                ),
                              ),
                              Gap(20),
                              BlocBuilder<AuthViewBloc, AuthViewState>(
                                builder: (context, state) {
                                  if (state == AuthViewState.login) {
                                    return LoginFormWidget();
                                  } else {
                                    return RegisterFormWidget();
                                  }
                                },
                              ),
                            ],
                          )
                        : authViewBloc.state == AuthViewState.verifyCode
                        ? ResetPassword()
                        : ForgotPasswordWidget();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
