import 'package:career_flow/cors/utils/validators.dart';
import 'package:career_flow/cors/widgets/app_elevated_button.dart';
import 'package:career_flow/cors/widgets/app_text_fied.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_bloc.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_event.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_state.dart';
import 'package:career_flow/router/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({super.key});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  bool isPasswordVisible = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final authViewBloc = context.read<AuthViewBloc>();
    return BlocBuilder<AuthViewBloc, AuthViewState>(
      builder: (context, state) {
        return Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  AppTextFied(
                    label: "E-mail",
                    controller: emailController,
                    hintText: "john.doe@example.com",
                    leading: Icon(Iconsax.message),
                    obscureText: false,
                    validator: (value) => Validators.emailValidator(value),
                  ),
                  Gap(12),
                  AppTextFied(
                    label: "Password",
                    controller: passwordController,
                    hintText: "********",
                    leading: Icon(Iconsax.lock),
                    trailing: InkWell(
                      onTap: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                      child: Icon(
                        isPasswordVisible ? Iconsax.eye : Iconsax.eye_slash,
                      ),
                    ),
                    obscureText: !isPasswordVisible,
                    validator: (value) => Validators.passwordValidator(value),
                  ),
                  Gap(8),
                  // forgot password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        authViewBloc.add(SwitchToForgotPasswordEvent());
                      },
                      child: Text(
                        "Forgot Password?",
                        style: textTheme.titleSmall?.copyWith(
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                  Gap(40),
                  AppElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        print("Form is valid");
                        print(emailController.text);
                        print(passwordController.text);
                        context.pushReplacement(RouteNames.main);
                      }
                    },
                    text: "Login",
                    icon: Icon(Iconsax.login),
                  ),
                  Gap(40),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
