import 'package:career_flow/cors/utils/validators.dart';
import 'package:career_flow/cors/widgets/app_elevated_button.dart';
import 'package:career_flow/cors/widgets/app_text_fied.dart';
import 'package:career_flow/router/route_names.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class RegisterFormWidget extends StatefulWidget {
  const RegisterFormWidget({super.key});

  @override
  State<RegisterFormWidget> createState() => _RegisterFormWidgetState();
}

class _RegisterFormWidgetState extends State<RegisterFormWidget> {
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isFormValid = false;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    fullNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Fields marked with (*) are required",
            style: textTheme.bodyMedium?.copyWith(color: Colors.grey),
          ),
        ),
        Gap(20),
        Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextFied(
                label: "Full Name",
                controller: fullNameController,
                hintText: "John Doe",
                leading: Icon(Iconsax.user),
                obscureText: false,
                validator: (value) => Validators.fullNameValidator(value),
                required: true,
              ),
              Gap(12),
              AppTextFied(
                label: "E-mail",
                controller: emailController,
                hintText: "john.doe@example.com",
                leading: Icon(Iconsax.message),
                obscureText: false,
                validator: (value) => Validators.emailValidator(value),
                required: true,
              ),
              Gap(12),
              AppTextFied(
                label: "Password",
                controller: passwordController,
                hintText: "********",
                leading: Icon(Iconsax.lock),
                required: true,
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
              Gap(12),

              AppTextFied(
                label: "Confirm Password",
                controller: confirmPasswordController,
                hintText: "********",
                leading: Icon(Iconsax.lock),
                required: true,
                trailing: InkWell(
                  onTap: () {
                    setState(() {
                      isConfirmPasswordVisible = !isConfirmPasswordVisible;
                    });
                  },
                  child: Icon(
                    isConfirmPasswordVisible ? Iconsax.eye : Iconsax.eye_slash,
                  ),
                ),
                obscureText: !isConfirmPasswordVisible,
                validator: (value) => Validators.passwordMatchValidator(
                  passwordController.text,
                  value,
                ),
              ),

              Gap(40),
              AppElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    print("Form is valid");
                    print(emailController.text);
                    print(passwordController.text);
                    print(fullNameController.text);
                    context.pushReplacement(RouteNames.main);
                  }
                },
                text: "Register",
                icon: Icon(Iconsax.user_add),
              ),
              Gap(40),
            ],
          ),
        ),
      ],
    );
  }
}
