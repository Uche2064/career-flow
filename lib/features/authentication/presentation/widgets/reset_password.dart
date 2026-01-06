import 'package:career_flow/cors/widgets/app_elevated_button.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_bloc.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authViewBloc = context.read<AuthViewBloc>();
    return SizedBox(
      child: Column(
        children: [
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: theme.textTheme.bodyLarge,
              text: "A rest password link was sent to ",
              children: [
                TextSpan(
                  text: "john.doe@example.com. ",
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text:
                      "Please check your inbox or spams for the verification code.",
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          Gap(40),
          AppElevatedButton(
            onPressed: () {
              authViewBloc.add(SwitchToLoginEvent());
            },
            text: "Back to Login",
          ),
        ],
      ),
    );
  }
}
