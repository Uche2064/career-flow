import 'package:career_flow/cors/utils/validators.dart';
import 'package:career_flow/cors/widgets/app_elevated_button.dart';
import 'package:career_flow/cors/widgets/app_text_fied.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_bloc.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_event.dart';
import 'package:career_flow/router/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class ForgotPasswordWidget extends StatelessWidget {
  const ForgotPasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final authViewBloc = context.read<AuthViewBloc>();
    return SizedBox(
      child: Column(
        children: [
          Text("A reset password link will be sent to your email"),
          Gap(20),
          Form(
            key: formKey,
            child: AppTextFied(
              label: "E-mail",
              controller: emailController,
              obscureText: false,
              hintText: "john.doe@example.com",
              leading: Icon(Iconsax.message),
              validator: (value) => Validators.emailValidator(value),
            ),
          ),
          Gap(20),
          AppElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                print(emailController.text);
                authViewBloc.add(SwitchToVerifyCodeEvent());
              }
            },
            text: "Send",
            icon: Icon(Iconsax.send_1),
          ),
        ],
      ),
    );
  }
}
