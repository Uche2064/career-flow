import 'package:career_flow/cors/theme/app_theme.dart';
import 'package:career_flow/cors/theme/theme_cubit.dart';
import 'package:career_flow/features/authentication/bloc/auth/authentication_bloc.dart';
import 'package:career_flow/features/authentication/bloc/auth_view/auth_view_bloc.dart';
import 'package:career_flow/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => AuthenticationBloc()),
        BlocProvider(create: (_) => AuthViewBloc()),
      ],
      child: CareerFlowApp(),
    ),
  );
}

class CareerFlowApp extends StatelessWidget {
  const CareerFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp.router(
          title: "Career Flow",
          themeMode: themeMode,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          routerConfig: AppRouter.router,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
